From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.numba: 0.67.0 -> 0.68.0
Date: Sat, 21 Nov 2026 22:09:06 +0000
Message-ID: <591501.patch.48df33205733@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/48df3320573387fff1dd3233b929c3d8f8af1c7b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://numba.readthedocs.io/en/stable/release/0.68.0-notes.html
---
 pkgs/development/python-modules/numba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index ea3475c8cafb..05db2226af73 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -56,7 +56,7 @@ let
       "${addDriverRunpath.driverLink}/lib";
 in
 buildPythonPackage (finalAttrs: {
-  version = "0.67.0";
+  version = "0.68.0";
   pname = "numba";
   pyproject = true;
 
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/numba/_version.py
     '';
-    hash = "sha256-xQFJSO9kcRwyNx/G/ALQXZWE6+4wL1Dz+5kIDXK5Eow=";
+    hash = "sha256-ESDEhvodemsIFOUsp/Bpj4DGbUf/w4ALE28+8zp6Crc=";
   };
 
   patches = lib.optionals cudaSupport [
