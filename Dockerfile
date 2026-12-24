
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY index.jsp .

RUN mkdir -p src/main/webapp
RUN cp index.jsp src/main/webapp/index.jsp

RUN mvn clean package

FROM tomcat:9.0-jdk17-temurin

COPY --from=build /app/target/java-project-1.0.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 80

CMD ["catalina.sh", "run"]
