create database contact_management ; 
use contact_management ; 

create table company (
company_id INT primary key auto_increment ,
company_name varchar ( 45 ) , 
street varchar ( 45 )  ,
city varchar ( 45 ) , 
state varchar ( 2 ) , 
zip varchar ( 10 ) 
);


INSERT INTO Company (company_id , company_name , Street, City, State, Zip)
VALUES 
(1, 'Urban Outfitters Inc.', '123 Silicon Ave', 'San Jose', 'CA', '95112'),
(2, 'Green Earth Ltd.', '456 Forest Rd', 'Portland', 'OR', '97205'),
(3, 'Skyline Builders', '789 Highrise Blvd', 'Chicago', 'IL', '60601'),
(4, 'Oceanic Ventures', '321 Marine Dr', 'Miami', 'FL', '33101'),
(5, 'Toll Brothers', '555 Summit St', 'Denver', 'CO', '80203'),
(6, 'NextGen Retail', '100 Commerce Ln', 'Dallas', 'TX', '75201'),
(7, 'HealthFirst Medical', '212 Wellness Way', 'Boston', 'MA', '02108'),
(8, 'AgriFuture Corp.', '98 Harvest Rd', 'Des Moines', 'IA', '50309'),
(9, 'AutoDrive Co.', '17 Motor Pkwy', 'Detroit', 'MI', '48226'),
(10, 'SmartWare LLC', '233 Tech Blvd', 'Austin', 'TX', '73301');



create table contact ( 
contact_id INT primary key , 
company_id INT , 
first_name varchar ( 45 ) , 
last_name varchar ( 45 ) , 
street varchar ( 45 ) , 
city varchar ( 45 ) ,
state varchar ( 2 ) , 
zip varchar ( 10 ) , 
IsMain Boolean ,
email varchar ( 45 ) ,
Phone varchar ( 12 ) 
) ; 

INSERT INTO Contact (contact_id , company_id, first_name, last_name, Street, City, State, Zip, IsMain, Email, Phone)
VALUES
(1, 1, 'Alice', 'Johnson', '123 Silicon Ave', 'San Jose', 'CA', '95112', TRUE, 'alice.j@techinnovators.com', '408-555-1001'),
(2, 2, 'Brian', 'Smith', '456 Forest Rd', 'Portland', 'OR', '97205', TRUE, 'brian.s@greenearth.com', '503-555-2002'),
(3, 3, 'Cynthia', 'Lee', '789 Highrise Blvd', 'Chicago', 'IL', '60601', TRUE, 'c.lee@skylinebuild.com', '312-555-3003'),
(4, 4, 'Derek', 'Nguyen', '321 Marine Dr', 'Miami', 'FL', '33101', TRUE, 'd.nguyen@oceanicventures.com', '305-555-4004'),
(5, 5, 'Jack', 'Lee', '555 Summit St', 'Denver', 'CO', '80203', TRUE, 'j.lee@peaksolutions.com', '720-555-5005'),
(6, 6, 'Frank', 'Lopez', '100 Commerce Ln', 'Dallas', 'TX', '75201', TRUE, 'frank.lopez@nextgenretail.com', '214-555-6006'),
(7, 7, 'Grace', 'Taylor', '212 Wellness Way', 'Boston', 'MA', '02108', TRUE, 'grace.t@healthfirst.com', '617-555-7007'),
(8, 8, 'Hannah', 'Moore', '98 Harvest Rd', 'Des Moines', 'IA', '50309', TRUE, 'h.moore@agrifuture.com', '515-555-8008'),
(9, 9, 'Ian', 'Kim', '17 Motor Pkwy', 'Detroit', 'MI', '48226', TRUE, 'ian.kim@autodriveco.com', '313-555-9009'),
(10, 10, 'Julia', 'Reed', '233 Tech Blvd', 'Austin', 'TX', '73301', TRUE, 'j.reed@smartware.com', '512-555-1010');

create table employee (
employee_id INT primary key ,
first_name varchar ( 45 ) , 
last_name varchar ( 45 ) , 
salary decimal ( 10 ,2 ) , 
hire_date date , 
job_title varchar ( 25 ) , 
email varchar ( 45 ) , 
phone varchar ( 12 ) 
) ; 



	INSERT INTO Employee (employee_id , first_name , last_name , salary , hire_date , job_title , email , phone )
VALUES
(1, 'Sarah', 'Miller', 75000.00, '2020-06-15', 'Project Manager', 'sarah.m@company.com', '555-123-4567'),
(2, 'James', 'Anderson', 62000.00, '2021-03-22', 'Software Engineer', 'james.a@company.com', '555-234-5678'),
(3, 'Linda', 'Garcia', 58000.00, '2019-11-08', 'HR Specialist', 'linda.g@company.com', '555-345-6789'),
(4, 'Lesley', 'Bland', 87000.00, '2018-07-12', 'Senior Developer', 'lesley.b@company.com', '555-456-7890'),
(5, 'Emily', 'Davis', 54000.00, '2022-01-05', 'Marketing Analyst', 'emily.d@company.com', '555-567-8901'),
(6, 'Dianne', 'Connors', 93000.00, '2017-10-03', 'Data Scientist', 'dianne.c@company.com', '555-678-9012'),
(7, 'Jessica', 'Martinez', 69000.00, '2021-09-19', 'UI Designer', 'jessica.m@company.com', '555-789-0123'),
(8, 'William', 'Taylor', 61000.00, '2020-12-11', 'QA Engineer', 'william.t@company.com', '555-890-1234'),
(9, 'Karen', 'Hernandez', 79000.00, '2019-04-23', 'Product Owner', 'karen.h@company.com', '555-901-2345'),
(10, 'David', 'Lee', 56000.00, '2023-06-01', 'Business Analyst', 'david.l@company.com', '555-012-3456');

create table contact_employee (
contact_employee_id INT PRIMARY KEY ,
contact_id INT , 
employee_id INT , 
contact_date date , 
description varchar(100) 
); 

INSERT INTO contact_employee ( contact_employee_id , contact_id , employee_id , contact_date , description )
VALUES
(1, 1, 2, '2024-12-01', 'Discussed software project scope and deadlines.'),
(2, 3, 1, '2025-01-15', 'Reviewed contract requirements and deliverables.'),
(3, 5, 3, '2025-03-10', 'Initial HR onboarding contact with company representative.'),
(4, 4, 3, '2025-02-05', 'HR policy clarification.'),
(5, 5, 5, '2025-02-20', 'Marketing strategy discussion.'),
(6, 5, 6, '2025-03-01', 'Data analysis collaboration.'),
(7, 7, 7, '2025-03-12', 'UI/UX review session.'),
(8, 8, 8, '2025-03-25', 'QA feedback and bug reporting.'),
(9, 9, 9, '2025-04-05', 'Product roadmap planning.'),
(10, 10, 10, '2025-04-15', 'Business analysis kickoff meeting.');

-- 4 

update employee 
set phone = '215-555-8800'
where first_name = 'Lesley' and last_name = 'Bland' ; 

select * from employee ; 

-- 5 

update company 
set company_name = 'Urban Outfitters ' 
where company_name = 'Urban outfitters Inc. ' ;



 

-- 7

select e.first_name , e.last_name 
from contact c  
join contact_employee ce on c.contact_id = ce.contact_id 
join employee e on ce.employee_id = e.employee_id 
where c.company_id IN( 
select company_id from company where company_name = 'Toll Brothers'  
); 

    
    -- 8                      " % " 
-- one type of wild card 

-- 'C%' matches any string that starts with "c"
-- Example - "cat" , "cow" 

-- '%cat' matches any strings that contains "cat" anywhere 

--                           "_" ( underscore)

-- 'x_z' matches string like "xyz" 
--  '_ _ d' matches any three character string ending in "d" 
-- Example "bad" 



          -- 9
 -- complexity to simplicity 
 --  systematic process of organizing data to reduce redundancy and improve data integrity . 
 
 
        -- 10
        
 -- Join is a command clause that combines records from two or more tables in a database . 
 
     -- 11 
     
  -- DDL ( data definition language ) 
  -- used for creation 
  -- create - used to create new database 
  -- Alt - used to modify the structure of existing database 
  -- drop - used to delete database 
  -- Truncate - used to remove all rows from the table 
  
  -- DCL ( data control language )
  -- control - to grant permission 
  -- revoke - take back the permisison 
  
  -- DML ( data manipulation language ) 
  -- insert - to insert the values in table 
  -- update - to update the values 
  -- delete - to delete the table 
  
       -- 12 
 
 -- role - to combine records from two or more tables in database 
 
-- types 

-- inner join
-- left join
-- right join
-- full outer join 
-- cross join 
          



