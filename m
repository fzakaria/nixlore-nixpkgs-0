From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.deap: 1.4.3 -> 1.4.4
Date: Tue, 16 Jun 2026 13:39:04 +0000
Message-ID: <532326.patch.7b33a17b224f@nixpkgs.nixlore.dev>
In-Reply-To: <532326@nixpkgs.nixlore.dev>
References: <532326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532326/commits/7b33a17b224fdfab37edeb0253de1f01d7ca6df8
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deap/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
index 2be31098ba88..370aa72af51e 100644
--- a/pkgs/development/python-modules/deap/default.nix
+++ b/pkgs/development/python-modules/deap/default.nix
@@ -3,14 +3,14 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  matplotlib,
+  moocore,
   numpy,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "deap";
-  version = "1.4.3";
+  version = "1.4.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "deap";
-    hash = "sha256-fJcIj7BYNb3CVb7EdcsOd43itD5Ey++/K81lWu7IZf0=";
+    hash = "sha256-UNS9kk/KWhaj26i/2xFApV6cJM5QgWq09Wg9LzHC1zQ=";
   };
 
   build-system = [
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    matplotlib
+    moocore
     numpy
   ];
 
