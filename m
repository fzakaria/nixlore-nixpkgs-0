From: "Quoc Anh Nguyen" <nguyen@qa.id.vn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 9router: 0.5.86 -> 0.5.99
Date: Mon, 12 Oct 2026 12:23:47 +0000
Message-ID: <573175.patch.9316e6613c68@nixpkgs.nixlore.dev>
In-Reply-To: <573175@nixpkgs.nixlore.dev>
References: <573175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573175/commits/9316e6613c686f2f89179817c39df6da3fcd84e6
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9router/package-lock.json | 11 +++++++++--
 pkgs/by-name/_9/_9router/package.nix       |  6 +++---
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_9/_9router/package-lock.json b/pkgs/by-name/_9/_9router/package-lock.json
index 38a1a878cfb5..2129888ee818 100644
--- a/pkgs/by-name/_9/_9router/package-lock.json
+++ b/pkgs/by-name/_9/_9router/package-lock.json
@@ -1,15 +1,16 @@
 {
   "name": "9router",
-  "version": "0.5.75",
+  "version": "0.5.99",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "9router",
-      "version": "0.5.75",
+      "version": "0.5.99",
       "hasInstallScript": true,
       "license": "MIT",
       "dependencies": {
+        "confbox": "^0.2.4",
         "enquirer": "^2.4.1",
         "node-forge": "^1.3.3",
         "node-machine-id": "^1.1.12",
@@ -41,6 +42,12 @@
         "node": ">=8"
       }
     },
+    "node_modules/confbox": {
+      "version": "0.2.4",
+      "resolved": "https://registry.npmjs.org/confbox/-/confbox-0.2.4.tgz",
+      "integrity": "sha512-ysOGlgTFbN2/Y6Cg3Iye8YKulHw+R2fNXHrgSmXISQdMnomY6eNDprVdW9R5xBguEqI954+S6709UyiO7B+6OQ==",
+      "license": "MIT"
+    },
     "node_modules/enquirer": {
       "version": "2.4.1",
       "resolved": "https://registry.npmjs.org/enquirer/-/enquirer-2.4.1.tgz",
diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
index 7f02d5023c9d..a058b323200a 100644
--- a/pkgs/by-name/_9/_9router/package.nix
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -9,14 +9,14 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "9router";
-  version = "0.5.86";
+  version = "0.5.99";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/9router/-/9router-${finalAttrs.version}.tgz";
-    hash = "sha256-djgKrsZ19tbGQ5GEhYaMrolk7aU5wXVPClACTHYB2zI=";
+    hash = "sha256-uz1EiuxtYbWANgMsYO8VdDJVtiMyiJPCScLOOkYhNjQ=";
   };
 
-  npmDepsHash = "sha256-L1FsPonQR0CkezH6A3fQdIUwb5Tzd269CFO6NhhXbGQ=";
+  npmDepsHash = "sha256-R3RFTB7Trm75fbVsCtFo+wb/jRTrIG4ZC5kKDQdQHKo=";
 
   postPatch = ''
     # devDependencies only drive the upstream bundling step, which the tarball
