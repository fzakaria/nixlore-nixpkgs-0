From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebuff: 1.0.512 -> 1.0.533
Date: Mon, 24 Nov 2025 03:17:11 +0000
Message-ID: <464444.patch.c2b29d730ff2@nixpkgs.nixlore.dev>
In-Reply-To: <464444@nixpkgs.nixlore.dev>
References: <464444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464444/commits/c2b29d730ff28d8d5338e070d2b7ade71eca6cd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebuff/package-lock.json | 19 +++++--------------
 pkgs/by-name/co/codebuff/package.nix       |  6 +++---
 2 files changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/co/codebuff/package-lock.json b/pkgs/by-name/co/codebuff/package-lock.json
index 3f71ae423ea3..5e13403fd11e 100644
--- a/pkgs/by-name/co/codebuff/package-lock.json
+++ b/pkgs/by-name/co/codebuff/package-lock.json
@@ -5,7 +5,7 @@
   "packages": {
     "": {
       "dependencies": {
-        "codebuff": "^1.0.512"
+        "codebuff": "^1.0.533"
       }
     },
     "node_modules/chownr": {
@@ -18,13 +18,14 @@
       }
     },
     "node_modules/codebuff": {
-      "version": "1.0.512",
-      "resolved": "https://registry.npmjs.org/codebuff/-/codebuff-1.0.512.tgz",
-      "integrity": "sha512-LmVPBLYAYRVzyelfhqlF67bwSAVAHiSlJZe5Iv8M+VjeNpaUl5sNmShjx3PZWDdkUhlwWyqNZY83owseu7cX3w==",
+      "version": "1.0.533",
+      "resolved": "https://registry.npmjs.org/codebuff/-/codebuff-1.0.533.tgz",
+      "integrity": "sha512-kEZ7S/oJ23wKFxlwBfqXlT2nXYPqGOUeneIbSccguMRyYGONEQm7LDdZCgIB/YiDa8AEHvGztuywC9QUHNrVBg==",
       "cpu": [
         "x64",
         "arm64"
       ],
+      "hasInstallScript": true,
       "license": "MIT",
       "os": [
         "darwin",
@@ -32,7 +33,6 @@
         "win32"
       ],
       "dependencies": {
-        "commander": "^12.0.0",
         "tar": "^6.2.0"
       },
       "bin": {
@@ -43,15 +43,6 @@
         "node": ">=16"
       }
     },
-    "node_modules/commander": {
-      "version": "12.1.0",
-      "resolved": "https://registry.npmjs.org/commander/-/commander-12.1.0.tgz",
-      "integrity": "sha512-Vw8qHK3bZM9y/P10u3Vib8o/DdkvA2OtPtZvD871QKjy74Wj1WSKFILMPRPSdUSx5RFK1arlJzEtA4PkFgnbuA==",
-      "license": "MIT",
-      "engines": {
-        "node": ">=18"
-      }
-    },
     "node_modules/fs-minipass": {
       "version": "2.1.0",
       "resolved": "https://registry.npmjs.org/fs-minipass/-/fs-minipass-2.1.0.tgz",
diff --git a/pkgs/by-name/co/codebuff/package.nix b/pkgs/by-name/co/codebuff/package.nix
index 2903f39602e5..ce99ce0934ff 100644
--- a/pkgs/by-name/co/codebuff/package.nix
+++ b/pkgs/by-name/co/codebuff/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "codebuff";
-  version = "1.0.512";
+  version = "1.0.533";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/codebuff/-/codebuff-${version}.tgz";
-    hash = "sha256-RwvrASHienoqxrlNmY6gcGzMuMkhd9yZhp0DTLlmHHg=";
+    hash = "sha256-UZXMRHtz3f5MJKwdsc3EdXuqNaWUIAjQ+BoKReeedTY=";
   };
 
-  npmDepsHash = "sha256-wsRiRg9W5rw5xFCNNDw545yptupUmPse1Lu8jz3VMHA=";
+  npmDepsHash = "sha256-2Qo54tHwvFtg3wczc4nlJWe0wbUMmeThapQ5+xW86v0=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
