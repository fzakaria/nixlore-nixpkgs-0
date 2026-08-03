From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] command-code: update to 1.19.0
Date: Mon, 03 Aug 2026 11:24:48 +0000
Message-ID: <548781.patch.e18db7b9facd@nixpkgs.nixlore.dev>
In-Reply-To: <548781@nixpkgs.nixlore.dev>
References: <548781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548781/commits/e18db7b9facd13e9cf17d8ac2535c6d9cc31966c
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/command-code/package-lock.json | 4 ++--
 pkgs/by-name/co/command-code/package.json      | 2 +-
 pkgs/by-name/co/command-code/package.nix       | 6 +++---
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/command-code/package-lock.json b/pkgs/by-name/co/command-code/package-lock.json
index 5e60a68ff057..fed04eb79dc6 100644
--- a/pkgs/by-name/co/command-code/package-lock.json
+++ b/pkgs/by-name/co/command-code/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "command-code",
-  "version": "1.15.0",
+  "version": "1.19.0",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "command-code",
-      "version": "1.15.0",
+      "version": "1.19.0",
       "license": "UNLICENSED",
       "dependencies": {
         "@ai-sdk/anthropic": "^3.0.77",
diff --git a/pkgs/by-name/co/command-code/package.json b/pkgs/by-name/co/command-code/package.json
index d6e5954632ab..82ca3b1f1015 100644
--- a/pkgs/by-name/co/command-code/package.json
+++ b/pkgs/by-name/co/command-code/package.json
@@ -1,6 +1,6 @@
 {
   "name": "command-code",
-  "version": "1.15.0",
+  "version": "1.19.0",
   "description": "Command Code, coding agent that continuously learns your coding taste. Best coding agent for open models.",
   "type": "module",
   "engines": {
diff --git a/pkgs/by-name/co/command-code/package.nix b/pkgs/by-name/co/command-code/package.nix
index c3da67e5c360..352dc4493149 100644
--- a/pkgs/by-name/co/command-code/package.nix
+++ b/pkgs/by-name/co/command-code/package.nix
@@ -6,13 +6,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "command-code";
-  version = "1.15.0";
+  version = "1.19.0";
 
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://registry.npmjs.org/command-code/-/command-code-${finalAttrs.version}.tgz";
-    hash = "sha256-WIFmU7glEE5IJlI/a0G+WDjTdfbh3VD3h298Tf9eB2w=";
+    hash = "sha256-ZkwzsfP/LSMx7VyB5c2dGrYYKNapgSQDxjtA5T89Ze0=";
   };
 
   # required until https://github.com/CommandCodeAI/command-code/issues/621 is fixed
@@ -21,7 +21,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-9fXgFM4nEfFv5nBpUxfWO7jJsVkJ5aaiA9YGaReNTzI=";
+  npmDepsHash = "sha256-/t3Jtko0WsWL7SiYW+Ml2QLn3MRwcFIPapK5vvL7Wwk=";
 
   dontNpmBuild = true;
 
