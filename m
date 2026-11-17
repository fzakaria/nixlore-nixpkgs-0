From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.fastjsonschema: 2.21.2 -> 2.22.3
Date: Tue, 17 Nov 2026 09:42:29 +0000
Message-ID: <589427.patch.3b5835c0ccda@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/3b5835c0ccda9cce2ec16f230e1f4f10e27cad3e
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/horejsek/python-fastjsonschema/compare/v2.21.2...v2.22.3
---
 pkgs/development/python-modules/fastjsonschema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastjsonschema/default.nix b/pkgs/development/python-modules/fastjsonschema/default.nix
index fbf17c993198..0fe38ef23a5e 100644
--- a/pkgs/development/python-modules/fastjsonschema/default.nix
+++ b/pkgs/development/python-modules/fastjsonschema/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "fastjsonschema";
-  version = "2.21.2";
+  version = "2.22.3";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     repo = "python-fastjsonschema";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-EV7/vPYeJSG2uTLpENso9WhcR98/ZTbanKffJfmfZz4=";
+    hash = "sha256-KbgY8wJW5BHo1EUZzY+dUlNN4Bk/8DFHxQHkVNHoHKA=";
   };
 
   build-system = [ setuptools ];
