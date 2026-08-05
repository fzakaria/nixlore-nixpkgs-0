From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.python-aidot: 0.3.53 -> 0.3.56
Date: Wed, 05 Aug 2026 17:37:54 +0000
Message-ID: <549606.patch.300fa1af7701@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/300fa1af77014017061c118c6a03bf05feedc1c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AiDot-Development-Team/python-AiDot/releases/tag/v0.3.56
---
 pkgs/development/python-modules/python-aidot/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-aidot/default.nix b/pkgs/development/python-modules/python-aidot/default.nix
index edca63c16594..88c6ad833977 100644
--- a/pkgs/development/python-modules/python-aidot/default.nix
+++ b/pkgs/development/python-modules/python-aidot/default.nix
@@ -6,19 +6,20 @@
   setuptools,
   aiohttp,
   cryptography,
+  dacite,
   requests,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-aidot";
-  version = "0.3.53";
+  version = "0.3.56";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AiDot-Development-Team";
     repo = "python-AiDot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wo3eadMg1HxMjoGpiDSUImw36qN3zC5QrIAaEwdvbS8=";
+    hash = "sha256-6C1+uuTVq/0xsIse6d3+tm6H84PGFIUYvgYffU8XUQs=";
   };
 
   build-system = [ setuptools ];
@@ -26,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     cryptography
+    dacite
     requests
   ];
 
