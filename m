From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.setupmeta: 3.8.0 -> 3.9.0
Date: Wed, 18 Feb 2026 09:49:46 +0000
Message-ID: <491709.patch.d7ec2699986e@nixpkgs.nixlore.dev>
In-Reply-To: <491709@nixpkgs.nixlore.dev>
References: <491709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491709/commits/d7ec2699986e8bb1f47a203e3c5ad66f94099616
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/codrsquad/setupmeta/compare/v3.8.0...v3.9.0
---
 pkgs/development/python-modules/setupmeta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setupmeta/default.nix b/pkgs/development/python-modules/setupmeta/default.nix
index a4e47d389859..3a10a7520d4a 100644
--- a/pkgs/development/python-modules/setupmeta/default.nix
+++ b/pkgs/development/python-modules/setupmeta/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "setupmeta";
-  version = "3.8.0";
+  version = "3.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codrsquad";
     repo = "setupmeta";
     tag = "v${version}";
-    hash = "sha256-2SKiIkwfmXVOQBKBNUmw4SjiVpyLjIMpSHNA9IQxqwY=";
+    hash = "sha256-ONl+hFvMkUmPbzbeduCrqidGrKZvbWE0wTvaZMhs64w=";
   };
 
   preBuild = ''
