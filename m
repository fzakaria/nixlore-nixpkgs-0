From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlobject: remove paste from dependencies
Date: Sat, 04 Jul 2026 18:05:35 +0000
Message-ID: <538451.patch.3baf5a75f47b@nixpkgs.nixlore.dev>
In-Reply-To: <538451@nixpkgs.nixlore.dev>
References: <538451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538451/commits/3baf5a75f47bbf66a50a7b83c7fae2d91ca2ec48
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not listed in install_requires.
---
 pkgs/development/python-modules/sqlobject/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/sqlobject/default.nix b/pkgs/development/python-modules/sqlobject/default.nix
index f789b97a0eb2..a30641837290 100644
--- a/pkgs/development/python-modules/sqlobject/default.nix
+++ b/pkgs/development/python-modules/sqlobject/default.nix
@@ -5,8 +5,6 @@
   pytestCheckHook,
   setuptools,
   formencode,
-  pastedeploy,
-  paste,
   pydispatcher,
 }:
 
@@ -26,8 +24,6 @@ buildPythonPackage rec {
 
   dependencies = [
     formencode
-    paste
-    pastedeploy
     pydispatcher
   ];
 
