From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebuff: 1.0.533 -> 1.0.540
Date: Sat, 06 Dec 2025 15:54:17 +0000
Message-ID: <468455.patch.f8ea2c048cc4@nixpkgs.nixlore.dev>
In-Reply-To: <468455@nixpkgs.nixlore.dev>
References: <468455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468455/commits/f8ea2c048cc4b190f73773b5ef96dcf15a6ed349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebuff/package-lock.json | 8 ++++----
 pkgs/by-name/co/codebuff/package.nix       | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/codebuff/package-lock.json b/pkgs/by-name/co/codebuff/package-lock.json
index 5e13403fd11e..6efc8a852a07 100644
--- a/pkgs/by-name/co/codebuff/package-lock.json
+++ b/pkgs/by-name/co/codebuff/package-lock.json
@@ -5,7 +5,7 @@
   "packages": {
     "": {
       "dependencies": {
-        "codebuff": "^1.0.533"
+        "codebuff": "^1.0.540"
       }
     },
     "node_modules/chownr": {
@@ -18,9 +18,9 @@
       }
     },
     "node_modules/codebuff": {
-      "version": "1.0.533",
-      "resolved": "https://registry.npmjs.org/codebuff/-/codebuff-1.0.533.tgz",
-      "integrity": "sha512-kEZ7S/oJ23wKFxlwBfqXlT2nXYPqGOUeneIbSccguMRyYGONEQm7LDdZCgIB/YiDa8AEHvGztuywC9QUHNrVBg==",
+      "version": "1.0.540",
+      "resolved": "https://registry.npmjs.org/codebuff/-/codebuff-1.0.540.tgz",
+      "integrity": "sha512-mlNld49vsoHZZPw55oqboT0PpLCMafop5VTlR9XqxZxO9c2qGs730pCNURqOygaFUwRAVjF61os8Idyn3SroOA==",
       "cpu": [
         "x64",
         "arm64"
diff --git a/pkgs/by-name/co/codebuff/package.nix b/pkgs/by-name/co/codebuff/package.nix
index ce99ce0934ff..6bdacd2a8d73 100644
--- a/pkgs/by-name/co/codebuff/package.nix
+++ b/pkgs/by-name/co/codebuff/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "codebuff";
-  version = "1.0.533";
+  version = "1.0.540";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/codebuff/-/codebuff-${version}.tgz";
-    hash = "sha256-UZXMRHtz3f5MJKwdsc3EdXuqNaWUIAjQ+BoKReeedTY=";
+    hash = "sha256-k5JbnNSGle1qWKSXTaR/xdNdovB4UY201SKS2BK637E=";
   };
 
-  npmDepsHash = "sha256-2Qo54tHwvFtg3wczc4nlJWe0wbUMmeThapQ5+xW86v0=";
+  npmDepsHash = "sha256-xvB+D8cOAA+YP4MdM8lByuP7QmSItTKi/uKPfiuy6pc=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
