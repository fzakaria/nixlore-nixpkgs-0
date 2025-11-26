From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.hass-nabucasa: 1.5.1 -> 1.6.1
Date: Wed, 26 Nov 2025 21:10:14 +0000
Message-ID: <465375.patch.70391f471ab9@nixpkgs.nixlore.dev>
In-Reply-To: <465375@nixpkgs.nixlore.dev>
References: <465375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465375/commits/70391f471ab91895862a95e78e75dc9bdd50f903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabucasa/hass-nabucasa/compare/1.5.1...1.6.1

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/1.6.0
           https://github.com/NabuCasa/hass-nabucasa/releases/tag/1.6.1
---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index a5480e992abe..66c13729c251 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -11,6 +11,7 @@
   fetchFromGitHub,
   freezegun,
   josepy,
+  litellm,
   pycognito,
   pyjwt,
   pytest-aiohttp,
@@ -30,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "hass-nabucasa";
-  version = "1.5.1";
+  version = "1.6.1";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -39,7 +40,7 @@ buildPythonPackage rec {
     owner = "nabucasa";
     repo = "hass-nabucasa";
     tag = version;
-    hash = "sha256-BYRVr8YWYG+6vmCFCEJH0v2s+EpefDxmcBMHkXHRCrA=";
+    hash = "sha256-LBJPzMosSgfdONu2preIBKmlKhY4P+jFTmR8u2BKCZI=";
   };
 
   postPatch = ''
@@ -51,7 +52,6 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "acme"
-    "josepy"
     "snitun"
   ];
 
@@ -64,6 +64,7 @@ buildPythonPackage rec {
     ciso8601
     cryptography
     josepy
+    litellm
     pycognito
     pyjwt
     sentence-stream
