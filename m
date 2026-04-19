From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.rich-tables: 0.8.0 -> 0.9.0
Date: Sun, 19 Apr 2026 12:36:13 +0000
Message-ID: <511378.patch.09a21a4890c3@nixpkgs.nixlore.dev>
In-Reply-To: <511378@nixpkgs.nixlore.dev>
References: <511378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511378/commits/09a21a4890c3bae34fe71cf2f058691b909b3f33
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/snejus/rich-tables/compare/0.8.0...0.9.0
---
 pkgs/development/python-modules/rich-tables/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index d9bd75de0a9e..7fd8038aa9d8 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -8,6 +8,7 @@
 
   # dependencies
   coloraide,
+  decorator,
   humanize,
   multimethod,
   platformdirs,
@@ -25,14 +26,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "rich-tables";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snejus";
     repo = "rich-tables";
     tag = finalAttrs.version;
-    hash = "sha256-rqzqquVs0zWcAmwmsmw7BLgeyXpzFI6pAhY+K1l/fL4=";
+    hash = "sha256-6sXWrFP8TDBcFaGCymsZfHL8bfsRbj63VZCeY1H6h/Y=";
   };
 
   build-system = [
@@ -41,6 +42,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     coloraide
+    decorator
     humanize
     multimethod
     platformdirs
