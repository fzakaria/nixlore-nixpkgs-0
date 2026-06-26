From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flexcache: remove unused dependency pytest-mpl
Date: Fri, 26 Jun 2026 21:47:41 +0000
Message-ID: <535829.patch.46ce48acd11c@nixpkgs.nixlore.dev>
In-Reply-To: <535829@nixpkgs.nixlore.dev>
References: <535829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535829/commits/46ce48acd11ce2d79f83a980f9540e8baaf891ea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flexcache/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/flexcache/default.nix b/pkgs/development/python-modules/flexcache/default.nix
index 5e1389986fb7..76276a0bf567 100644
--- a/pkgs/development/python-modules/flexcache/default.nix
+++ b/pkgs/development/python-modules/flexcache/default.nix
@@ -13,7 +13,6 @@
 
   # checks
   pytestCheckHook,
-  pytest-mpl,
 }:
 
 buildPythonPackage rec {
@@ -38,7 +37,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-mpl
   ];
 
   pythonImportsCheck = [ "flexcache" ];
