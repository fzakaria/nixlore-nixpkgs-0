From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.tinyhtml5: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:08:07 +0000
Message-ID: <591501.patch.2275e1e8d964@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/2275e1e8d964ed6024171461ae88f1bc67bc79a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinyhtml5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinyhtml5/default.nix b/pkgs/development/python-modules/tinyhtml5/default.nix
index 215c97897208..78a6e2744751 100644
--- a/pkgs/development/python-modules/tinyhtml5/default.nix
+++ b/pkgs/development/python-modules/tinyhtml5/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   webencodings,
   pytestCheckHook,
 }:
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    flit-core
+    flit-core_3
   ];
 
   dependencies = [
