From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.pylint: 4.0.6-unstable-2026-07-14 -> 4.0.7
Date: Wed, 07 Oct 2026 18:12:03 +0000
Message-ID: <571450.patch.e8e2bbfd37c5@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/e8e2bbfd37c565ddb99de1885dbfbb595f2fcc1b
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylint/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index 3b652e44ba07..c37b95a46cda 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -10,6 +10,7 @@
   mccabe,
   platformdirs,
   py,
+  pyprojectVersionPatchHook,
   pytest-timeout,
   pytest-xdist,
   pytest7CheckHook,
@@ -23,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylint";
-  version = "4.0.6-unstable-2026-07-14";
+  version = "4.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,6 +36,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     astroid
     dill
