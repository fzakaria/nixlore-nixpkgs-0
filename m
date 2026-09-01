From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikits-odes-daepack: fix versioning
Date: Tue, 01 Sep 2026 05:36:41 +0000
Message-ID: <558680.patch.ac5338454dd6@nixpkgs.nixlore.dev>
In-Reply-To: <558680@nixpkgs.nixlore.dev>
References: <558680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558680/commits/ac5338454dd64421a15920b22c61f008a578895e
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/scikits-odes-daepack/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scikits-odes-daepack/default.nix b/pkgs/development/python-modules/scikits-odes-daepack/default.nix
index 83b4f1776b77..111a763dc6d8 100644
--- a/pkgs/development/python-modules/scikits-odes-daepack/default.nix
+++ b/pkgs/development/python-modules/scikits-odes-daepack/default.nix
@@ -3,6 +3,7 @@
   gfortran,
   meson-python,
   numpy,
+  pyprojectVersionPatchHook,
   scikits-odes-core,
 }:
 
@@ -16,6 +17,7 @@ buildPythonPackage rec {
   build-system = [
     meson-python
     numpy
+    pyprojectVersionPatchHook
   ];
 
   nativeBuildInputs = [ gfortran ];
