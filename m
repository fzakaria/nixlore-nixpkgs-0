From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.sqlframe: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:08:29 +0000
Message-ID: <591501.patch.666dd4ed548d@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/666dd4ed548dfa3ad36eb2cb5b44c7a4510b60ff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail with exit code 3 (internal error) on pytest 9.2.
---
 pkgs/development/python-modules/sqlframe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlframe/default.nix b/pkgs/development/python-modules/sqlframe/default.nix
index 998729853732..6905f415d974 100644
--- a/pkgs/development/python-modules/sqlframe/default.nix
+++ b/pkgs/development/python-modules/sqlframe/default.nix
@@ -33,7 +33,7 @@
   pytest-forked,
   pytest-postgresql,
   pytest-xdist,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -81,7 +81,7 @@ buildPythonPackage rec {
     pytest-forked
     pytest-postgresql
     pytest-xdist
-    pytestCheckHook
+    pytest9_1CheckHook
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
