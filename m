From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-dactyl: 2.0.7 -> 2.1.0
Date: Thu, 11 Dec 2025 06:59:58 +0000
Message-ID: <469826.patch.a2fb4850db78@nixpkgs.nixlore.dev>
In-Reply-To: <469826@nixpkgs.nixlore.dev>
References: <469826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469826/commits/a2fb4850db78988826114acb39fe9c9a139f4849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iamkubi/pydactyl/compare/v2.0.7...v2.1.0

Changelog: https://github.com/iamkubi/pydactyl/releases/tag/v2.1.0
---
 pkgs/development/python-modules/py-dactyl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-dactyl/default.nix b/pkgs/development/python-modules/py-dactyl/default.nix
index c5b669024b07..bab4f248a9e5 100644
--- a/pkgs/development/python-modules/py-dactyl/default.nix
+++ b/pkgs/development/python-modules/py-dactyl/default.nix
@@ -1,4 +1,5 @@
 {
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   lib,
@@ -9,19 +10,20 @@
 
 buildPythonPackage rec {
   pname = "py-dactyl";
-  version = "2.0.7";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamkubi";
     repo = "pydactyl";
     tag = "v${version}";
-    hash = "sha256-4WzQQs4WP5AwO8idZsP6J71CwnoD1ilC5Tpcepnf26c=";
+    hash = "sha256-1bvdJ9ATF0cRy7WE8H2IV2WIMbiSnRnelGpWIN7VBRQ=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     requests
   ];
 
