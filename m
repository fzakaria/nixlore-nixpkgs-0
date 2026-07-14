From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.alphaessopenapi: fix pname
Date: Tue, 14 Jul 2026 15:39:05 +0000
Message-ID: <541843.patch.183931a1cf10@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/183931a1cf10eabd1acc1fb604f9c7902496c60e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alphaessopenapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alphaessopenapi/default.nix b/pkgs/development/python-modules/alphaessopenapi/default.nix
index 4cb1eef1aaf0..4eae01bd254f 100644
--- a/pkgs/development/python-modules/alphaessopenapi/default.nix
+++ b/pkgs/development/python-modules/alphaessopenapi/default.nix
@@ -7,7 +7,7 @@
   voluptuous,
 }:
 buildPythonPackage rec {
-  pname = "alphaess";
+  pname = "alphaessopenapi";
   version = "0.0.19";
   pyproject = true;
 
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "CharlesGillanders";
     repo = "alphaess-openAPI";
     tag = version;
-    sha256 = "sha256-wdwA1MIQrkZCT4zIf8WXyq0+F+peC/auVtjDJ8ZZyxE=";
+    hash = "sha256-wdwA1MIQrkZCT4zIf8WXyq0+F+peC/auVtjDJ8ZZyxE=";
   };
 
   build-system = [ setuptools ];
