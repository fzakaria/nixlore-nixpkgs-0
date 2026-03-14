From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyosmium: 4.2.0 -> 4.3.0
Date: Sat, 14 Mar 2026 18:10:49 +0000
Message-ID: <499879.patch.7658fc661334@nixpkgs.nixlore.dev>
In-Reply-To: <499879@nixpkgs.nixlore.dev>
References: <499879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499879/commits/7658fc6613342cb56d64638587e95f880199653c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyosmium/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyosmium/default.nix b/pkgs/development/python-modules/pyosmium/default.nix
index 8efc166544b0..925c8730b17f 100644
--- a/pkgs/development/python-modules/pyosmium/default.nix
+++ b/pkgs/development/python-modules/pyosmium/default.nix
@@ -5,7 +5,6 @@
   cmake,
   libosmium,
   protozero,
-  boost,
   expat,
   bzip2,
   zlib,
@@ -23,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "pyosmium";
-  version = "4.2.0";
+  version = "4.3.0";
   pyproject = true;
 
   disabled = isPyPy;
@@ -32,7 +31,7 @@ buildPythonPackage rec {
     owner = "osmcode";
     repo = "pyosmium";
     tag = "v${version}";
-    hash = "sha256-AkldgvZmn1CLa9Ze7RHBhL5wLLJ+mBnNj+yyV98nzZ8=";
+    hash = "sha256-baLa3Zy67kbUBGoDqJjfO/ICSbr7cNYY8bUuVfcy3yQ=";
   };
 
   build-system = [
@@ -45,7 +44,6 @@ buildPythonPackage rec {
   buildInputs = [
     libosmium
     protozero
-    boost
     expat
     bzip2
     zlib
