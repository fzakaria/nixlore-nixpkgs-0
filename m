From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-yaml: 1.9.1 -> 1.9.3
Date: Thu, 13 Aug 2026 00:41:46 +0000
Message-ID: <552073.patch.a892f76eb871@nixpkgs.nixlore.dev>
In-Reply-To: <552073@nixpkgs.nixlore.dev>
References: <552073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552073/commits/a892f76eb8710eb0cb5baca08840348926af333c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/coc-yaml/package-lock-fix.patch        | 32 ++++++++++---------
 pkgs/by-name/co/coc-yaml/package.nix          |  6 ++--
 2 files changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/co/coc-yaml/package-lock-fix.patch b/pkgs/by-name/co/coc-yaml/package-lock-fix.patch
index 9475bac1997f..63de3f15f73f 100644
--- a/pkgs/by-name/co/coc-yaml/package-lock-fix.patch
+++ b/pkgs/by-name/co/coc-yaml/package-lock-fix.patch
@@ -1,23 +1,23 @@
-diff --git i/package-lock.json w/package-lock.json
-index 294a466..424d557 100644
---- i/package-lock.json
-+++ w/package-lock.json
+diff --git a/package-lock.json b/package-lock.json
+index d96d168..99249d7 100644
+--- a/package-lock.json
++++ b/package-lock.json
 @@ -1,12 +1,12 @@
  {
    "name": "coc-yaml",
--  "version": "1.9.0",
-+  "version": "1.9.1",
+-  "version": "1.9.1",
++  "version": "1.9.3",
    "lockfileVersion": 3,
    "requires": true,
    "packages": {
      "": {
        "name": "coc-yaml",
--      "version": "1.9.0",
-+      "version": "1.9.1",
+-      "version": "1.9.1",
++      "version": "1.9.3",
        "license": "MIT",
        "dependencies": {
          "prettier": "2.0.5"
-@@ -27,6 +27,8 @@
+@@ -28,6 +28,8 @@
      },
      "node_modules/@chemzqm/tsconfig": {
        "version": "0.0.3",
@@ -26,7 +26,7 @@ index 294a466..424d557 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -464,6 +466,8 @@
+@@ -779,6 +781,8 @@
      },
      "node_modules/ansi-styles": {
        "version": "6.1.0",
@@ -35,7 +35,7 @@ index 294a466..424d557 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -533,6 +537,8 @@
+@@ -921,6 +925,8 @@
      },
      "node_modules/fs-extra": {
        "version": "10.0.0",
@@ -44,7 +44,7 @@ index 294a466..424d557 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -546,11 +552,15 @@
+@@ -947,6 +953,8 @@
      },
      "node_modules/graceful-fs": {
        "version": "4.2.9",
@@ -53,6 +53,8 @@ index 294a466..424d557 100644
        "dev": true,
        "license": "ISC"
      },
+@@ -985,6 +993,8 @@
+     },
      "node_modules/jsonfile": {
        "version": "6.1.0",
 +      "resolved": "https://registry.npmjs.org/jsonfile/-/jsonfile-6.1.0.tgz",
@@ -60,7 +62,7 @@ index 294a466..424d557 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -562,6 +572,8 @@
+@@ -1033,6 +1043,8 @@
      },
      "node_modules/prettier": {
        "version": "2.0.5",
@@ -69,7 +71,7 @@ index 294a466..424d557 100644
        "license": "MIT",
        "bin": {
          "prettier": "bin-prettier.js"
-@@ -572,6 +584,8 @@
+@@ -1064,6 +1076,8 @@
      },
      "node_modules/request-light": {
        "version": "0.5.7",
@@ -78,7 +80,7 @@ index 294a466..424d557 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -591,6 +605,8 @@
+@@ -1171,6 +1185,8 @@
      },
      "node_modules/universalify": {
        "version": "2.0.0",
diff --git a/pkgs/by-name/co/coc-yaml/package.nix b/pkgs/by-name/co/coc-yaml/package.nix
index 8d289d16851c..796a1d2ab536 100644
--- a/pkgs/by-name/co/coc-yaml/package.nix
+++ b/pkgs/by-name/co/coc-yaml/package.nix
@@ -6,20 +6,20 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "coc-yaml";
-  version = "1.9.1";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     owner = "neoclide";
     repo = "coc-yaml";
     tag = finalAttrs.version;
-    hash = "sha256-JzIajdgVOVJupxmHrw9GuGDZS863YaUa5FomT2tqBpc=";
+    hash = "sha256-PNNhDOIhN4uk505jabKoPeXfZHHLLhEy75wnRyRVeLA=";
   };
 
   patches = [
     ./package-lock-fix.patch
   ];
 
-  npmDepsHash = "sha256-2XFXeF2ork6cPrYU2avpXSoAvLa7If6AtYtBGoxL/2g=";
+  npmDepsHash = "sha256-A+GgdQOF6vPO2mKV668iopXoZos1V7SawMtnig/8mYg=";
 
   npmBuildScript = "prepare";
 
