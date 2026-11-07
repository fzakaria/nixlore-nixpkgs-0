From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylint-odoo: fix build
Date: Sat, 07 Nov 2026 21:55:15 +0000
Message-ID: <584710.patch.19cba95777f4@nixpkgs.nixlore.dev>
In-Reply-To: <584710@nixpkgs.nixlore.dev>
References: <584710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584710/commits/19cba95777f4b8ecc617daf242ac65394b8b98bd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylint-odoo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pylint-odoo/default.nix b/pkgs/development/python-modules/pylint-odoo/default.nix
index 7f2c2b88c64c..d63c6852b3d2 100644
--- a/pkgs/development/python-modules/pylint-odoo/default.nix
+++ b/pkgs/development/python-modules/pylint-odoo/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  pylint,
   pylint-plugin-utils,
   pytestCheckHook,
   setuptools,
@@ -26,6 +27,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    pylint
     pylint-plugin-utils
   ];
 
