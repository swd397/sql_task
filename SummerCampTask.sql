/*
TASK 1: Create a database model for youth summer camp program

Note:	
	There was no mention to only use the columns in orange bubble for first two tables.
	So, added additional columns (camp_id, camper_id) as primary columns to have unique values.
	The third table will be used to connect the first two tables.
*/

--Declare camper_detail table
DECLARE @camp_detail TABLE (
  		camp_id INT IDENTITY(01,1) PRIMARY KEY,
      camp_title VARCHAR(50) NOT NULL,
  		start_date DATE NOT NULL,
  		end_date DATE NOT NULL,
  		price INT,
  		capacity INT
    );

--Declare camper_detail table
DECLARE @camper_detail TABLE (
  		camper_id INT IDENTITY(0001,1) PRIMARY KEY,
      firstname VARCHAR(50) NOT NULL,
  		middlename VARCHAR(50),
  		lastname VARCHAR(50) NOT NULL,
  		dob DATE,
  		gender VARCHAR(1),
  		email VARCHAR(50),
  		personalphone VARCHAR(10) 
    );
    
--Declare camp table
DECLARE @camp TABLE (
  		camp_id INT UNIQUE,
  		camper_id INT UNIQUE
    );
    
    
/*
TASK 2: Create a script to populate 5000 random people 
*/
--Declare table for first name of girls
DECLARE @firstname_girl TABLE (
  		firstname VARCHAR(50) 
  	);
--Declare table for first name of boys
DECLARE @firstname_boy TABLE (
  		firstname VARCHAR(50) 
  	);
--Declare table for last name 
DECLARE @lastname TABLE (
  		lastname VARCHAR(50) 
  	);

--Insert values to temporary table to generate names    
INSERT INTO @firstname_girl (firstname)
VALUES ('Vani'),
('Usha'),
('Hema'),
('Malini'),
('Sheela'),
('Jasmine'),
('Jancy'),
('Apsara'),
('Indhu'),
('Alice'),
('Meera'),
('Tanvi'),
('Rani'),
('Tulsi'),
('Fiona'),
('Sita'),
('Daisy'),
('Tara'),
('Brinda'),
('Tina'),
('Mina'),
('Geeta'),
('Gaby'),
('Veni'),
('Anu'),
('Shuba'),
('Harini'),
('Priya'),
('Leela'),
('Gowri'),
('Reema'),
('Hira'),
('Jeevi'),
('Janu'),
('Pinky'),
('Kirti'),
('Magizh'),
('Mathi'),
('Nila'),
('Akshara'),
('Laila'),
('Nita'),
('Pari'),
('Uma'),
('Ritu'),
('Esha'),
('Quincy'),
('Dimple'),
('Mala'),
('Kaveri'),
('Laura'),
('Ganga'),
('Faro'),
('Asha'),
('Kira'),
('Varsha'),
('Veera'),
('Winnie'),
('Pooja'),
('Roma'),
('Yami'),
('Harsha'),
('Zara'),
('Ishu'),
('Neha'),
('Maha'),
('Poorni'),
('Kia'),
('Urmila'),
('Shri'),
('Alia'),
('Ela'),
('Linda'),
('Sandra'),
('Anita'),
('Rita'),
('Gina'),
('Dara'),
('Yumi'),
('Lola'),
('Priti'),
('Toshi'),
('Kushi'),
('Rose'),
('Jana'),
('Kala'),
('Bama'),
('Lakshmi'),
('Radha'),
('Valli'),
('Jeya'),
('Devi'),
('Mumta'),
('Guna'),
('Minu'),
('Nivi'),
('Ira'),
('Lali'),
('Julie'),
('Jenni');

INSERT INTO @firstname_boy (firstname)
VALUES ('Sunil'),
('Ram'),
('Sam'),
('Tom'),
('Charles'),
('Kiran'),
('Bala'),
('Kumar'),
('Murugan'),
('Jay'),
('Siva'),
('Kanna'),
('Lalit'),
('Mohan'),
('Eshwar'),
('Srinivas'),
('Hari'),
('Vinit'),
('Ravi'),
('Sundar'),
('Gugan'),
('Shankar'),
('Sekar'),
('Ramesh'),
('Muhammad'),
('Giri'),
('Joy'),
('Pratik'),
('Akash'),
('Abhay'),
('Vinay'),
('Pugal'),
('Timon'),
('Oswald'),
('Henry'),
('Sher'),
('Harsit'),
('Naren'),
('Asif'),
('Ganesh'),
('Yama'),
('Loki'),
('Tarun'),
('Babar'),
('Sridar'),
('Raj'),
('Fred'),
('Kartik'),
('Iman'),
('Greg');

INSERT INTO @lastname (lastname)
VALUES ('Rao'),
('Sharma'),
('Patil'),
('Shinde'),
('Vaidya'),
('Shetty'),
('Reddy'),
('Brown'),
('Howard'),
('White'),
('Krishnan'),
('Jade'),
('Pearl'),
('Swaminathan'),
('Sundaram'),
('Campbell'),
('Bell'),
('Das'),
('Bhat'),
('Bose'),
('Chawla'),
('Dutta'),
('Garg'),
('Jain'),
('Kapoor'),
('Mahal'),
('Pandey'),
('Rajagopal'),
('Raman'),
('Sastri'),
('Seth'),
('Singh'),
('Shukla'),
('Takur'),
('Varma'),
('Vyas'),
('Bais'),
('Yadav'),
('Tiwari'),
('Shankar'),
('Pichai'),
('Shah'),
('Khan'),
('Roy'),
('Mehra'),
('Mishra'),
('More'),
('Nath'),
('Om'),
('Rai');

--Combining firstnames of boys and girls for random name generation and then, inserting them into the @camper_detail
WITH GirlFirstName(fname_g) AS
	(
    SELECT firstname FROM @firstname_girl
	)
, BoyFirstName(fname_b) AS
	(
    SELECT firstname FROM @firstname_boy
	)
, LastName(lname) AS
	(
    SELECT lastname FROM @lastname
	)
, NamesTogether (fname, lname, gender, rn1, rn2) AS
(
    SELECT fname_g as fname, 
    		  lname,
 			 'f' as gender,
        	  ROW_NUMBER() over (ORDER BY NEWID()) rn1,
  			  NULL
    FROM GirlFirstName
    CROSS JOIN LastName
  	UNION 
  	SELECT fname_b as fname, 
    		  lname,
  			  'm' as gender,
  			  NULL,
        	  ROW_NUMBER() over (ORDER BY NEWID()) rn2
    FROM BoyFirstName
    CROSS JOIN LastName	
)

INSERT INTO @camper_detail (firstname, middlename, lastname, gender, email)
SELECT fname, '', lname, gender, lower(fname)+lower(lname)+'@gmail.com'
FROM NamesTogether
WHERE ISNULL(rn1,0) <= 3250
AND ISNULL(rn2,0) <= 1750
ORDER BY NEWID();

--Declare a table for storing random birthdates temporarily
DECLARE @tempbirthdate TABLE(
  			id INT IDENTITY(1,1),
			dob DATE
			);

--Random birthdates for the rest (considering only 18 to 19 year olds)
DECLARE @year19start DATE = '2006-09-18'
DECLARE @year18end DATE = '2007-09-19'

INSERT INTO @tempbirthdate (dob)
SELECT TOP 1750 DATEADD(DAY, ABS(CHECKSUM(NEWID())) % (1 + DATEDIFF(DAY, @year19start, @year18end)), @year19start)
FROM @camper_detail
ORDER BY NEWID();
    
--Random birthdates for 15 to 17 year olds
DECLARE @year17start DATE = '2008-09-18'
DECLARE @year15end DATE = '2010-09-19'

INSERT INTO @tempbirthdate (dob)
SELECT TOP 1000 DATEADD(DAY, ABS(CHECKSUM(NEWID())) % (1 + DATEDIFF(DAY, @year17start, @year15end)), @year17start)
FROM @camper_detail
ORDER BY NEWID();

--Random birthdates for 13 to 14 year olds
DECLARE @year14start DATE = '2011-09-18'
DECLARE @year13end DATE = '2012-09-19'

INSERT INTO @tempbirthdate (dob)
SELECT TOP 1350 DATEADD(DAY, ABS(CHECKSUM(NEWID())) % (1 + DATEDIFF(DAY, @year14start, @year13end)), @year14start)
FROM @camper_detail
ORDER BY NEWID();
    
--Random birthdates for 7 to 12 year olds
DECLARE @year12start DATE = '2013-09-18';
DECLARE @year7end DATE = '2018-09-19';

INSERT INTO @tempbirthdate (dob)
SELECT TOP 900	DATEADD(DAY, ABS(CHECKSUM(NEWID())) % (1 + DATEDIFF(DAY, @year12start, @year7end)), @year12start)
FROM @camper_detail
ORDER BY NEWID();

--Inserting birthdates as per requirement
UPDATE @camper_detail 
SET dob = t.dob
FROM @tempbirthdate t
WHERE camper_id = id;

--select * from @camper_detail;

/*
TASK 3: Query to display data based on the given chart

Note:
	The age range of 7-19 years would come only under Gen Z and Gen Alpha. 
	So, the chart based on available data should only populate the above two values.
*/

SELECT CASE 
		WHEN gender = 'f'
			THEN 'Female'
		ELSE 'Male'
		END gender
	,0 thenum
	,'Genx' Generation
FROM @camper_detail
/*WHERE dob BETWEEN '1965-01-01'
		AND '1980-12-31'*/
GROUP BY gender

UNION

SELECT CASE 
		WHEN gender = 'f'
			THEN 'Female'
		ELSE 'Male'
		END gender
	,0 thenum
	,'Millenials' Generation
FROM @camper_detail
/*WHERE dob BETWEEN '1981-01-01'
		AND '1996-12-31'*/
GROUP BY gender

UNION

SELECT CASE 
		WHEN gender = 'f'
			THEN 'Female'
		ELSE 'Male'
		END gender
	,(COUNT(camper_id) * 100.0) / 5000  thenum
	,'GenZ' Generation
FROM @camper_detail
WHERE dob BETWEEN '1997-01-01'
		AND '2010-12-31'
GROUP BY gender

UNION

SELECT CASE 
		WHEN gender = 'f'
			THEN 'Female'
		ELSE 'Male'
		END gender
	,(COUNT(camper_id) * 100.0) / 5000 thenum
	,'GenAlpha' Generation
FROM @camper_detail
WHERE dob BETWEEN '2011-01-01'
		AND '2025-12-31'
GROUP BY gender
ORDER BY Generation
