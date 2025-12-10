From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgmpy: reduce test dependencies
Date: Wed, 10 Dec 2025 20:23:15 +0000
Message-ID: <469703.patch.7ff04e0790b3@nixpkgs.nixlore.dev>
In-Reply-To: <469703@nixpkgs.nixlore.dev>
References: <469703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469703/commits/7ff04e0790b30c3e5e6e47182b61a8d3c2eb6155
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgmpy/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index 9079a40236f4..2d0922df3a11 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -22,9 +22,7 @@
   # tests
   pytestCheckHook,
   pytest-cov-stub,
-  coverage,
   mock,
-  black,
 }:
 buildPythonPackage rec {
   pname = "pgmpy";
@@ -75,9 +73,7 @@ buildPythonPackage rec {
     pytestCheckHook
     # xdoctest
     pytest-cov-stub
-    coverage
     mock
-    black
   ];
 
   pythonImportsCheck = [ "pgmpy" ];
