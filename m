From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.arcam-fmj: 2.1.1 -> 3.0.0
Date: Wed, 07 Oct 2026 16:29:15 +0000
Message-ID: <571402.patch.a6d280ef0987@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/a6d280ef098752339947c61134a54f07e4681cbb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elupus/arcam_fmj/releases/tag/3.0.0
---
 pkgs/development/python-modules/arcam-fmj/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index b9e6da21963c..f76f57f12fe7 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -7,6 +7,7 @@
   aiohttp,
   attrs,
   defusedxml,
+  serialx,
   pytest-asyncio_0,
   pytest-aiohttp,
   pytest-mock,
@@ -15,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "arcam-fmj";
-  version = "2.1.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
     tag = version;
-    hash = "sha256-Oa/uCktLITzh3ZNW8RSCt6lYax0VmbAGW+coGnoiTpo=";
+    hash = "sha256-LHNJSvXcc14SJtPckqnZRaRl06po8vZoaIuP+W/jT5k=";
   };
 
   build-system = [ setuptools ];
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     aiohttp
     attrs
     defusedxml
+    serialx
   ];
 
   nativeCheckInputs = [
