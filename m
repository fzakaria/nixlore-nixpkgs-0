From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python313Packages.aiovodafone: 1.1.0 -> 1.2.1
Date: Sat, 30 Aug 2025 22:04:08 +0000
Message-ID: <438731.patch.ee003b6725a3@nixpkgs.nixlore.dev>
In-Reply-To: <438731@nixpkgs.nixlore.dev>
References: <438731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438731/commits/ee003b6725a3ed659757012d967b5eaf90343dcf
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chemelli74/aiovodafone/blob/v1.2.1/CHANGELOG.md
---
 pkgs/development/python-modules/aiovodafone/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
index d7cf9c1ad6ba..58544c789d9d 100644
--- a/pkgs/development/python-modules/aiovodafone/default.nix
+++ b/pkgs/development/python-modules/aiovodafone/default.nix
@@ -2,6 +2,7 @@
   lib,
   aiohttp,
   beautifulsoup4,
+  colorlog,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aiovodafone";
-  version = "1.1.0";
+  version = "1.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "chemelli74";
     repo = "aiovodafone";
     tag = "v${version}";
-    hash = "sha256-xz5NilxPN5KyC4NYmx4Ax0L3khtD2oo3s7gxXWclCI4=";
+    hash = "sha256-i4zsOHauKPq2b9LfWd4HYe04oOambbibHfNrJLiSSYw=";
   };
 
   build-system = [ poetry-core ];
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     beautifulsoup4
+    colorlog
   ];
 
   nativeCheckInputs = [
