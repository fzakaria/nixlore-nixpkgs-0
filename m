From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] python3Packages.augmax: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:54 +0000
Message-ID: <479910.patch.f6afe94e92bc@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/f6afe94e92bc2bad7313c901275e7e8817af454b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/augmax/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
index 2ddb285b7061..9573bd29a870 100644
--- a/pkgs/development/python-modules/augmax/default.nix
+++ b/pkgs/development/python-modules/augmax/default.nix
@@ -5,7 +5,6 @@
   jax,
   jaxlib,
   lib,
-  pythonOlder,
   setuptools,
 }:
 
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.3.3";
   pyproject = true;
 
-  disbaled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "khdlr";
     repo = "augmax";
