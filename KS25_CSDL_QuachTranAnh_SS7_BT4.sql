/*
nên sử dụng is not null thì sẽ hiệu quả hơn
*/
drop database if exists ss7bai4;
create database ss7bai4;
use ss7bai4;
create table courses(
id int primary key auto_increment,
name varchar(50) not null
);
create table enrollments(
id int primary key auto_increment,
course_id int,
foreign key (course_id)references courses(id)
);

INSERT INTO courses (name) VALUES 
('Java'), 
('Python'), 
('MySQL'), 
('HTML/CSS'), 
('JavaScript'), 
('ReactJS'), 
('Angular'), 
('Node.js'), 
('PHP'), 
('C++');

INSERT INTO enrollments (course_id) VALUES 
(1), 
(1), 
(2),     
(3), 
(3), 
(5),    
(8);

select * from courses
where id not in (
select course_id from enrollments
where course_id is not null
);