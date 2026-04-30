create database university_management;
use university_management;

-- bảng teachers
create table teachers (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    salary decimal(12,2) not null check (salary > 0)
);

-- bảng courses
create table courses (
    id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    credits int not null check (credits > 0),
    tuition_fee decimal(12,2) not null check (tuition_fee > 0),
    foreign key (teacher_id) references teachers(id)
);

-- bảng students
create table students (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    date_of_birth date not null,
    gender varchar(10) not null check (gender in ('male', 'female', 'other'))
);

-- bảng enrollments
create table enrollments (
    id int auto_increment primary key,
    student_id int not null,
    course_id int not null,
    enrollment_date date not null,
    score decimal(4,2) check (score between 0 and 10),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

-- dữ liệu teachers
insert into teachers (full_name, salary) values
('nguyen van an', 15000000),
('tran thi binh', 18000000),
('le quang huy', 20000000);

-- dữ liệu courses
insert into courses (course_name, teacher_id, credits, tuition_fee) values
('sql co ban', 1, 3, 2500000),
('lap trinh java', 1, 4, 3200000),
('cau truc du lieu', 2, 4, 3500000),
('mang may tinh', 2, 3, 2800000),
('tri tue nhan tao', 3, 4, 4000000),
('an toan thong tin', null, 3, 3000000);

-- dữ liệu students
insert into students (full_name, date_of_birth, gender) values
('pham minh duc', '2004-01-15', 'male'),
('nguyen thu ha', '2004-03-22', 'female'),
('tran quang vinh', '2003-07-10', 'male'),
('le thi mai', '2004-09-05', 'female'),
('hoang gia bao', '2003-12-18', 'male'),
('vu ngoc anh', '2004-06-30', 'female'),
('doan thanh nam', '2004-11-11', 'male'),
('bui khanh linh', '2003-08-25', 'female'),
('dang duc manh', '2004-04-17', 'male'),
('truong yen nhi', '2003-10-09', 'female');

-- dữ liệu enrollments
insert into enrollments (student_id, course_id, enrollment_date, score) values
(1, 1, '2025-01-10', 8.5),
(1, 2, '2025-01-12', 7.8),
(2, 1, '2025-01-11', 9.0),
(2, 3, '2025-01-15', 8.7),
(3, 2, '2025-01-13', 6.9),
(3, 4, '2025-01-18', 7.5),
(4, 3, '2025-01-20', 8.2),
(5, 5, '2025-01-21', 9.3),
(6, 1, '2025-01-22', 7.1),
(7, 6, '2025-01-23', null),
(8, 4, '2025-01-24', 8.8),
(8, 5, '2025-01-25', 9.1),
(9, 2, '2025-01-26', 6.5),
(10, 6, '2025-01-27', null),
(10, 3, '2025-01-28', 7.9);

-- tăng lương 10% cho giảng viên dạy các môn liên quan đến IT
update teachers
set salary = salary * 1.10
where id in (
    select  teacher_id
    from courses
    where course_name like '%IT%'
       or course_name like '%sql%'
);
