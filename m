From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.llvmlite: 0.49.0 -> 0.50.0
Date: Sat, 21 Nov 2026 22:09:05 +0000
Message-ID: <591501.patch.9e2357f9cdd0@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/9e2357f9cdd09aebd595ad33f186c3bbec93a29c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/numba/llvmlite/blob/v0.50.0/CHANGE_LOG
---
 pkgs/development/python-modules/llvmlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
index 78f8b68c68be..f08f2c7a65f3 100644
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -25,7 +25,7 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "llvmlite";
-  version = "0.49.0";
+  version = "0.50.0";
   pyproject = true;
 
   disabled = isPyPy;
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "numba";
     repo = "llvmlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AUte9llrcPl2z4ipkZ3PGeryDveZ9vj5oaBQtzGaT+w=";
+    hash = "sha256-JNnzfwMtQ2Hqdjs8QOr3KHFVulKCgkg0KHS9kDOvxSs=";
   };
 
   build-system = [
