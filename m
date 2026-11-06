From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dataform: 3.1.2 -> 3.1.3
Date: Fri, 06 Nov 2026 08:25:11 +0000
Message-ID: <583920.patch.166b3a9b0cb6@nixpkgs.nixlore.dev>
In-Reply-To: <583920@nixpkgs.nixlore.dev>
References: <583920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583920/commits/166b3a9b0cb6b83aecaa08ee8c541a80e5bd8635
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dataform/package-lock.json | 28 +++++++++++-----------
 pkgs/by-name/da/dataform/package.nix       |  6 ++---
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/da/dataform/package-lock.json b/pkgs/by-name/da/dataform/package-lock.json
index 20d824c8af35..f8cca4c20f2f 100644
--- a/pkgs/by-name/da/dataform/package-lock.json
+++ b/pkgs/by-name/da/dataform/package-lock.json
@@ -1,12 +1,12 @@
 {
     "name": "@dataform/cli",
-    "version": "3.1.2",
+    "version": "3.1.3",
     "lockfileVersion": 3,
     "requires": true,
     "packages": {
         "": {
             "name": "@dataform/cli",
-            "version": "3.1.2",
+            "version": "3.1.3",
             "license": "Apache-2.0",
             "dependencies": {
                 "@google-cloud/bigquery": "~8.3.0",
@@ -187,9 +187,9 @@
             }
         },
         "node_modules/@grpc/grpc-js": {
-            "version": "1.14.6",
-            "resolved": "https://registry.npmjs.org/@grpc/grpc-js/-/grpc-js-1.14.6.tgz",
-            "integrity": "sha512-SgC/B3/VZ8lTyOZ4Cwk6f1skWhmkNAaVfiX90qd5u1rRXGKk1//8FTUEN9GvOUq7rfWIqAYkA3CoyumYVpOS6g==",
+            "version": "1.14.7",
+            "resolved": "https://registry.npmjs.org/@grpc/grpc-js/-/grpc-js-1.14.7.tgz",
+            "integrity": "sha512-W4W/fcBMGRVtG6dW2c7cw2mnpS3hvbBd+oQXjh2iYFTZDk1JJmcNqkM5KSaPubQpamlUUurrlb7G1s9NJeERmQ==",
             "license": "Apache-2.0",
             "dependencies": {
                 "@grpc/proto-loader": "^0.8.0",
@@ -276,9 +276,9 @@
             }
         },
         "node_modules/@isaacs/cliui/node_modules/ansi-regex": {
-            "version": "6.4.0",
-            "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.4.0.tgz",
-            "integrity": "sha512-KzTVk2tCWAHtYrvvvaP8bJKJq2pVinhLcGEQdtLIYPbmNGNyYe8QwNaTUYQp2J7/vIsUKt5QCqAfUkYyG9DkOw==",
+            "version": "6.5.0",
+            "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.5.0.tgz",
+            "integrity": "sha512-zhvbbbdt1kbw7EJ9OQoxmQcuaNR9P5kTj7e/YdmOSU10aHWbycofJxA6jKfoEy3vlLdctOF9ZHaxLtmSm998wQ==",
             "license": "MIT",
             "engines": {
                 "node": ">=12"
@@ -438,9 +438,9 @@
             "license": "BSD-3-Clause"
         },
         "node_modules/@types/node": {
-            "version": "26.6.5",
-            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.5.tgz",
-            "integrity": "sha512-uMzsv9stDdofIZBx4UGh4Z9ZgXnGC9seRDscilBcTHAeOFk67MZg/k9bWVfO+bk4qZmG+l52hRnLwUiH2LnJTg==",
+            "version": "26.6.6",
+            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.6.tgz",
+            "integrity": "sha512-MzQj+8Kx3XI40OmUAE6Qoh58ZMNstNNMwn2nfd3qWsfe7nDNSqJNzes4njhz6AHwrSHOffSLwXU6yb474Q4aog==",
             "license": "MIT",
             "dependencies": {
                 "undici-types": "~8.9.0"
@@ -1774,9 +1774,9 @@
             "license": "MIT"
         },
         "node_modules/semver": {
-            "version": "7.8.5",
-            "resolved": "https://registry.npmjs.org/semver/-/semver-7.8.5.tgz",
-            "integrity": "sha512-Y7/KDsb8LjooZpwaqGyulO6DQlksgCncchHGk+sZIY4SBvUocMBEFH5Ur1fI4dV+Jvl0w6cjvucaIi40puRioA==",
+            "version": "7.8.6",
+            "resolved": "https://registry.npmjs.org/semver/-/semver-7.8.6.tgz",
+            "integrity": "sha512-9lpSSU4Mly3mrtruwLs1eLK6+gzbzqeBFwRNjIjE+9LuDpWdYctrQlQ3ej1Ilgi7gknpsTRnPoLP8DpCHqHIJw==",
             "license": "ISC",
             "bin": {
                 "semver": "bin/semver.js"
diff --git a/pkgs/by-name/da/dataform/package.nix b/pkgs/by-name/da/dataform/package.nix
index e8fec8d4e195..de047e0ef750 100644
--- a/pkgs/by-name/da/dataform/package.nix
+++ b/pkgs/by-name/da/dataform/package.nix
@@ -13,7 +13,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "dataform";
-  version = "3.1.2";
+  version = "3.1.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@dataform/cli/-/cli-${finalAttrs.version}.tgz";
-    hash = "sha256-izQX7CETn6JylC/sAchVsX6IuBwrSNJGUuDrEzOqv+s=";
+    hash = "sha256-cCYZYIHOCBkrs+Z0SG+7B5amrqrRAjLBl91bQksKG+A=";
   };
 
   # Inject the locally committed lockfile into the extracted source
@@ -30,7 +30,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-9VTs8H+T3vQ0EwWz9mvHwz/DwTkEmLeXnZqZASHepFI=";
+  npmDepsHash = "sha256-4ieSKXJMctYePnz+kgVG+hpYCbwve1BbFsNx6dEHci0=";
 
   dontNpmBuild = true;
 
