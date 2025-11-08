From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mozart-api: 4.1.1.116.6 -> 5.1.0.247.1
Date: Sat, 08 Nov 2025 05:05:10 +0000
Message-ID: <459663.patch.2e95fe075c8c@nixpkgs.nixlore.dev>
In-Reply-To: <459663@nixpkgs.nixlore.dev>
References: <459663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459663/commits/2e95fe075c8ced76f8f8151697e86a9823050c17
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/python-modules/mozart-api/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mozart-api/default.nix b/pkgs/development/python-modules/mozart-api/default.nix
index 61f13945c114..a0dbd6eed830 100644
--- a/pkgs/development/python-modules/mozart-api/default.nix
+++ b/pkgs/development/python-modules/mozart-api/default.nix
@@ -2,11 +2,11 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   poetry-core,
   aenum,
   aioconsole,
   aiohttp,
+  aiohttp-retry,
   inflection,
   pydantic,
   python-dateutil,
@@ -18,23 +18,21 @@
 
 buildPythonPackage rec {
   pname = "mozart-api";
-  version = "4.1.1.116.6";
+  version = "5.1.0.247.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchPypi {
     pname = "mozart_api";
     inherit version;
-    hash = "sha256-0TZHH/EXemsSysgfCzg66x5QhAEDUqRyg+qoK/3YuQA=";
+    hash = "sha256-//4mJh+Vf/NdnQmX19EOhn+Lx+BTMbZE5xwG6kXs84Y=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
-    aenum
     aioconsole
     aiohttp
+    aiohttp-retry
     inflection
     pydantic
     python-dateutil
