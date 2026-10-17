From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.habiticalib: use syrupy_5
Date: Sat, 17 Oct 2026 03:58:41 +0000
Message-ID: <575117.patch.10375b58e849@nixpkgs.nixlore.dev>
In-Reply-To: <575117@nixpkgs.nixlore.dev>
References: <575117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575117/commits/10375b58e8496ff9cf05aaad35fea78c96d22e9f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/habiticalib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/habiticalib/default.nix b/pkgs/development/python-modules/habiticalib/default.nix
index 38ec61bf89f1..644ac2b41bd8 100644
--- a/pkgs/development/python-modules/habiticalib/default.nix
+++ b/pkgs/development/python-modules/habiticalib/default.nix
@@ -13,7 +13,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
-  syrupy,
+  syrupy_5,
 }:
 
 buildPythonPackage rec {
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy
+    syrupy_5
   ];
 
   pythonImportsCheck = [ "habiticalib" ];
