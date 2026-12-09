FROM node:24.11.1-alpine3.22 AS build-env
COPY . /app
WORKDIR /app

RUN npm ci --omit=dev

FROM gcr.io/distroless/nodejs24-debian12
COPY --from=build-env /app /app
WORKDIR /app
CMD ["server.js"]
