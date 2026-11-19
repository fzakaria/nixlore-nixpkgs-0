From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.opack2: 0.0.1 -> 0.2.0
Date: Thu, 19 Nov 2026 06:52:00 +0000
Message-ID: <590252.patch.04afcdf78c64@nixpkgs.nixlore.dev>
In-Reply-To: <590252@nixpkgs.nixlore.dev>
References: <590252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590252/commits/04afcdf78c6477aa045d4a62b7b0694b9033757c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/doronz88/opack2/compare/v0.0.1...v0.2.0

Changelog: https://github.com/doronz88/opack2/releases/tag/v0.2.0
---
 pkgs/development/python-modules/opack2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/opack2/default.nix b/pkgs/development/python-modules/opack2/default.nix
index d2d4830cede0..6b29da530fd3 100644
--- a/pkgs/development/python-modules/opack2/default.nix
+++ b/pkgs/development/python-modules/opack2/default.nix
@@ -1,7 +1,7 @@
 {
   arrow,
   buildPythonPackage,
-  construct,
+  bytestruct,
   fetchFromGitHub,
   lib,
   pytestCheckHook,
@@ -10,21 +10,21 @@
 
 buildPythonPackage rec {
   pname = "opack2";
-  version = "0.0.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "opack2";
     tag = "v${version}";
-    hash = "sha256-7kRR4KOR3Wrya2YE8nL5laXrsnI1lSVZMBEij44J+T0=";
+    hash = "sha256-JOcfchR3ga2QyvtVEWhfIplP1BwwB0SaFY1qe869wuk=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     arrow
-    construct
+    bytestruct
   ];
 
   pythonImportsCheck = [ "opack2" ];
