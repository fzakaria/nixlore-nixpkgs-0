From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.angr: 10.0.5 -> 10.0.7
Date: Mon, 16 Nov 2026 22:48:07 +0000
Message-ID: <589217.patch.7bc558eae686@nixpkgs.nixlore.dev>
In-Reply-To: <589217@nixpkgs.nixlore.dev>
References: <589217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589217/commits/7bc558eae686e58539dc9f27aab73af2fd30ef5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr/compare/v10.0.5...v10.0.7
---
 pkgs/development/python-modules/angr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 620eec6fcd55..c953d425b452 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -48,7 +48,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "angr";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
-  version = "10.0.5";
+  version = "10.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -57,12 +57,12 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "angr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-memxffALYmcDNm1MgzgBom+5FNFKI4ympOJvY/NsHAg=";
+    hash = "sha256-/XiRMh60Mji4XKVMKG3lbL87tepR3c553E6BjW78Es8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-rlztS1GC5GCBHdr9VaeGNOp5ni0qcA8ot1RSJlXFuMI=";
+    hash = "sha256-EC14fYJHvRizizv2dPaiCJNUo90ief9ohqozoZweaaw=";
   };
 
   pythonRelaxDeps = [
