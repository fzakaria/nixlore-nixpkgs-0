From: "FatngatirBilek" <fathirbimashabri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] _9router: 0.5.119 -> 0.5.128
Date: Mon, 07 Dec 2026 06:58:58 +0000
Message-ID: <598636.patch.115162c31541@nixpkgs.nixlore.dev>
In-Reply-To: <598636@nixpkgs.nixlore.dev>
References: <598636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598636/commits/115162c31541e0fc01686620537aeeee3b977190
X-GitHub-Login: FatngatirBilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9router/package-lock.json | 14 +++++++-------
 pkgs/by-name/_9/_9router/package.nix       |  6 +++---
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/_9/_9router/package-lock.json b/pkgs/by-name/_9/_9router/package-lock.json
index 2129888ee818..a019303480b0 100644
--- a/pkgs/by-name/_9/_9router/package-lock.json
+++ b/pkgs/by-name/_9/_9router/package-lock.json
@@ -1,18 +1,18 @@
 {
   "name": "9router",
-  "version": "0.5.99",
+  "version": "0.5.128",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "9router",
-      "version": "0.5.99",
+      "version": "0.5.128",
       "hasInstallScript": true,
       "license": "MIT",
       "dependencies": {
         "confbox": "^0.2.4",
         "enquirer": "^2.4.1",
-        "node-forge": "^1.3.3",
+        "node-forge": "^1.4.3",
         "node-machine-id": "^1.1.12",
         "react": "19.2.1",
         "react-dom": "19.2.1"
@@ -21,7 +21,7 @@
         "9router": "cli.js"
       },
       "engines": {
-        "node": ">=18.0.0"
+        "node": ">=20.18.1"
       }
     },
     "node_modules/ansi-colors": {
@@ -62,9 +62,9 @@
       }
     },
     "node_modules/node-forge": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/node-forge/-/node-forge-1.4.0.tgz",
-      "integrity": "sha512-LarFH0+6VfriEhqMMcLX2F7SwSXeWwnEAJEsYm5QKWchiVYVvJyV9v7UDvUv+w5HO23ZpQTXDv/GxdDdMyOuoQ==",
+      "version": "1.4.4",
+      "resolved": "https://registry.npmjs.org/node-forge/-/node-forge-1.4.4.tgz",
+      "integrity": "sha512-T6VRRpF3+czIGcXW/LOeoD7Ej28d8CF1UMEAbJyJRUtYMvyXAgxUPW2kbUibumvV9LiUQAznJOFyeYclzSJMMg==",
       "license": "(BSD-3-Clause OR GPL-2.0)",
       "engines": {
         "node": ">= 6.13.0"
diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
index 7742f75a2397..814ea01b9ec7 100644
--- a/pkgs/by-name/_9/_9router/package.nix
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -9,14 +9,14 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "9router";
-  version = "0.5.119";
+  version = "0.5.128";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/9router/-/9router-${finalAttrs.version}.tgz";
-    hash = "sha256-V/nnrQhf+2Dd453b0yFBksSbnf0Q3A+mqAzrSZ8h2UE=";
+    hash = "sha256-lQ16/RufDFSICxWQm58l4bv+RBDLEqob0ON7zsxmFcM=";
   };
 
-  npmDepsHash = "sha256-R3RFTB7Trm75fbVsCtFo+wb/jRTrIG4ZC5kKDQdQHKo=";
+  npmDepsHash = "sha256-JoSk4+ofgrnr0e+isZNAV1LWfDBAuzEgZupVMLl8iQc=";
 
   postPatch = ''
     # devDependencies only drive the upstream bundling step, which the tarball
