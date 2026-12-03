From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.habiticalib: 0.4.7 -> 0.4.8
Date: Thu, 03 Dec 2026 01:24:57 +0000
Message-ID: <596878.patch.b5a9f407782c@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/b5a9f407782c4bf12b33035de7c588a2d117c968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/habiticalib/compare/v0.4.7...v0.4.8

Changelog: https://github.com/tr4nt0r/habiticalib/releases/tag/v0.4.8
---
 .../python-modules/habiticalib/default.nix           | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/habiticalib/default.nix b/pkgs/development/python-modules/habiticalib/default.nix
index 644ac2b41bd8..ce5834e8a5db 100644
--- a/pkgs/development/python-modules/habiticalib/default.nix
+++ b/pkgs/development/python-modules/habiticalib/default.nix
@@ -13,12 +13,12 @@
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
-  syrupy_5,
+  syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "habiticalib";
-  version = "0.4.7";
+  version = "0.4.8";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "tr4nt0r";
     repo = "habiticalib";
     tag = "v${version}";
-    hash = "sha256-ZZY7UnA4d4JNHGLMtaEGobAgzAwYDgL2SUGfxGABxTs=";
+    hash = "sha256-33MTIE17PCrOmAcVsAbFjH/jDuV2SX5G0obc82IwULk=";
   };
 
   build-system = [
@@ -35,10 +35,6 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "orjson"
-  ];
-
   dependencies = [
     aiohttp
     mashumaro
@@ -51,7 +47,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy_5
+    syrupy
   ];
 
   pythonImportsCheck = [ "habiticalib" ];
