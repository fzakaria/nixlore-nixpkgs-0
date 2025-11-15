From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iminuit: fix meta.changelog, use build-system
Date: Sat, 15 Nov 2025 15:30:29 +0000
Message-ID: <461955.patch.425e9e3fd454@nixpkgs.nixlore.dev>
In-Reply-To: <461955@nixpkgs.nixlore.dev>
References: <461955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461955/commits/425e9e3fd454a435b3e172ecac4ebfd2f7268994
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iminuit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iminuit/default.nix b/pkgs/development/python-modules/iminuit/default.nix
index 88f545992b0a..4261c2c24eca 100644
--- a/pkgs/development/python-modules/iminuit/default.nix
+++ b/pkgs/development/python-modules/iminuit/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     hash = "sha256-/7Oust4mxADQr/fit0V/ZM1gmklMRe5Xnv/ugbG8XXg=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cmake
     scikit-build-core
     pybind11
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/scikit-hep/iminuit";
-    changelog = "https://github.com/scikit-hep/iminuit/releases/tag/v{version}";
+    changelog = "https://github.com/scikit-hep/iminuit/releases/tag/v${version}";
     description = "Python interface for the Minuit2 C++ library";
     license = with licenses; [
       mit
