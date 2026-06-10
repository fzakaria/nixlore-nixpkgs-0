From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.checkdmarc: 5.15.4 -> 5.16.2
Date: Wed, 10 Jun 2026 20:58:29 +0000
Message-ID: <530511.patch.d50c7259dedd@nixpkgs.nixlore.dev>
In-Reply-To: <530511@nixpkgs.nixlore.dev>
References: <530511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530511/commits/d50c7259deddae3fb766bea69671495199bd204c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/domainaware/checkdmarc/blob/5.16.2/CHANGELOG.md
---
 pkgs/development/python-modules/checkdmarc/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/checkdmarc/default.nix b/pkgs/development/python-modules/checkdmarc/default.nix
index 636ce721286b..6f0dc73b3652 100644
--- a/pkgs/development/python-modules/checkdmarc/default.nix
+++ b/pkgs/development/python-modules/checkdmarc/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "checkdmarc";
-  version = "5.15.4";
+  version = "5.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domainaware";
     repo = "checkdmarc";
     tag = finalAttrs.version;
-    hash = "sha256-MafEl+5uZS490ZZqi74alOnbLfDyMGb5RK5CtyHUS60=";
+    hash = "sha256-kMGraYqxKu7rXRPX0dUAXYGljIxPuZwVDoa9FnSvFoQ=";
   };
 
   pythonRelaxDeps = [
@@ -54,8 +54,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "checkdmarc" ];
 
-  enabledTestPaths = [ "tests.py" ];
-
   disabledTests = [
     # Tests require network access
     "testBIMI"
