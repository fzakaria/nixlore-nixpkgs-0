From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sharkiq: 1.2.0 -> 1.4.0
Date: Thu, 11 Sep 2025 17:53:32 +0000
Message-ID: <442120.patch.d4898aa9f018@nixpkgs.nixlore.dev>
In-Reply-To: <442120@nixpkgs.nixlore.dev>
References: <442120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442120/commits/d4898aa9f018d0404fe2c66236c81fa704a04650
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/JeffResc/sharkiq/releases/tag/v1.4.0
---
 pkgs/development/python-modules/sharkiq/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sharkiq/default.nix b/pkgs/development/python-modules/sharkiq/default.nix
index 7649d7c7020e..14f17f42dfa0 100644
--- a/pkgs/development/python-modules/sharkiq/default.nix
+++ b/pkgs/development/python-modules/sharkiq/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiohttp,
+  auth0-python,
   buildPythonPackage,
   fetchFromGitHub,
   requests,
@@ -9,20 +10,21 @@
 
 buildPythonPackage rec {
   pname = "sharkiq";
-  version = "1.2.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JeffResc";
     repo = "sharkiq";
     tag = "v${version}";
-    hash = "sha256-bojLyL16DOFgbU8rglzBRxcgsHwaTQQAsJQZCaXo5pw=";
+    hash = "sha256-XPqrEE/GwIn4sqbhETRPhBBPkH8Je+LKoDV+qDb3Ry8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
+    auth0-python
     requests
   ];
 
