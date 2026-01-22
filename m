From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] philipstv: 3.0.1 -> 3.0.2
Date: Thu, 22 Jan 2026 19:47:29 +0000
Message-ID: <482783.patch.c1ec5315e7fb@nixpkgs.nixlore.dev>
In-Reply-To: <482783@nixpkgs.nixlore.dev>
References: <482783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482783/commits/c1ec5315e7fb5db08f4649aa993b5c1bad287e81
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/philipstv/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/philipstv/default.nix b/pkgs/development/python-modules/philipstv/default.nix
index 82ecfccb3130..6e4e0177cf9a 100644
--- a/pkgs/development/python-modules/philipstv/default.nix
+++ b/pkgs/development/python-modules/philipstv/default.nix
@@ -2,8 +2,8 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  poetry-core,
-  poetry-dynamic-versioning,
+  hatchling,
+  hatch-vcs,
   installShellFiles,
   pytestCheckHook,
   requests-mock,
@@ -17,19 +17,19 @@
 
 buildPythonPackage rec {
   pname = "philipstv";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bcyran";
     repo = "philipstv";
     tag = version;
-    hash = "sha256-9OlPaGruD6HDJArvIOb/pIVw5nqTUleDfxeYp2xBbEA=";
+    hash = "sha256-UJYxQ3R1bEoNkhm5FiFqQC4PbeEqsBKZYdqv5i5H7rg=";
   };
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatchling
+    hatch-vcs
   ];
 
   nativeBuildInputs = [
