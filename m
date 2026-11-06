From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.pyblu: 2.1.0 -> 2.2.0
Date: Fri, 06 Nov 2026 01:23:46 +0000
Message-ID: <583840.patch.f405cbcb42f8@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/f405cbcb42f8b58ae615e399c8eeee12d8cd0487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LouisChrist/pyblu/compare/v2.1.0...v2.2.0

Changelog: https://github.com/LouisChrist/pyblu/releases/tag/v2.2.0
---
 pkgs/development/python-modules/pyblu/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index df47f3aa584f..31214ee1cec8 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -1,13 +1,14 @@
 {
+  lib,
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  lib,
   lxml,
   mocket,
   pytest-asyncio,
   pytestCheckHook,
+  yarl,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     lxml
+    yarl
   ];
 
   pythonImportsCheck = [ "pyblu" ];
