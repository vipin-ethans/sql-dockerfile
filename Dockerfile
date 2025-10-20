FROM mysql:latest

ENV MYSQL_ROOT_PASSWORD=rootpass
ENV MYSQL_DATABASE=mydb

COPY init.sql /docker-entrypoint-initdb.d/

# Define volume (optional)
VOLUME ["/var/lib/mysql"]

EXPOSE 3306