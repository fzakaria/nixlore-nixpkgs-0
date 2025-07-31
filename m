From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript: 5.8.3 -> 5.9.2
Date: Thu, 31 Jul 2025 18:32:01 +0000
Message-ID: <429915.patch.ae3fb568bdba@nixpkgs.nixlore.dev>
In-Reply-To: <429915@nixpkgs.nixlore.dev>
References: <429915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429915/commits/ae3fb568bdbaee42b825f841960720eb4f35ae7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript/package-lock.json | 4 ++--
 pkgs/by-name/ty/typescript/package.nix       | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ty/typescript/package-lock.json b/pkgs/by-name/ty/typescript/package-lock.json
index d268b4eab061..37ce5b206452 100644
--- a/pkgs/by-name/ty/typescript/package-lock.json
+++ b/pkgs/by-name/ty/typescript/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "typescript",
-  "version": "5.8.3",
+  "version": "5.9.2",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "typescript",
-      "version": "5.8.3",
+      "version": "5.9.2",
       "license": "Apache-2.0",
       "bin": {
         "tsc": "bin/tsc",
diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
index 4ae9be0f2063..df00837bcdc3 100644
--- a/pkgs/by-name/ty/typescript/package.nix
+++ b/pkgs/by-name/ty/typescript/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "typescript";
-  version = "5.8.3";
+  version = "5.9.2";
 
   # Prefer npmjs over the GitHub repository for source code.
   # The TypeScript project typically publishes stable, versioned code to npmjs,
@@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
   #   - https://github.com/microsoft/TypeScript/pull/60150#issuecomment-2648791588, 5.8.3 includes this 5.9 breaking change
   src = fetchurl {
     url = "https://registry.npmjs.org/typescript/-/typescript-${finalAttrs.version}.tgz";
-    hash = "sha256-cuddvrksLm65o0y1nXT6tcLubzKgMkqJQF9hZdWgg3Q=";
+    hash = "sha256-Z6O8gugiuPRfZTqA/DqXMNIyFNNsg7qF3X9avr7oIGI=";
   };
 
   # The upstream GitHub repository's package-lock.json differs from the package.json in the npmjs tarball.
@@ -40,7 +40,7 @@ buildNpmPackage (finalAttrs: {
     mkdir -p node_modules
   '';
 
-  npmDepsHash = "sha256-f/7Dxwoz0qv7T3Ez4jeRvmu7PxhzObwczjO7JcEcCr4=";
+  npmDepsHash = "sha256-dyN94wmEA/jtiJCsEs/MoDSd6AFsaq2r25a/FeuqQ5k=";
   forceEmptyCache = true;
 
   dontNpmBuild = true;
