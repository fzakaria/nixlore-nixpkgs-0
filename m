From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.aiohttp-cors: pin to pytest 9.1
Date: Tue, 17 Nov 2026 09:43:14 +0000
Message-ID: <589427.patch.4a3fdd8342d0@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/4a3fdd8342d0ac3a96dd4c403f953634fe1fde0f
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of pytest fail on unset options.
---
 pkgs/development/python-modules/aiohttp-cors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-cors/default.nix b/pkgs/development/python-modules/aiohttp-cors/default.nix
index f2f17e78a805..36e7bb56d027 100644
--- a/pkgs/development/python-modules/aiohttp-cors/default.nix
+++ b/pkgs/development/python-modules/aiohttp-cors/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   aiohttp,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytest-aiohttp,
   setuptools,
 }:
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "aiohttp_cors" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytest9_1CheckHook
     pytest-aiohttp
   ];
 
