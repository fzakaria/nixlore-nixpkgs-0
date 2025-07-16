From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] urh: 2.9.8 -> 2.9.8-unstable-2025-07-07
Date: Wed, 16 Jul 2025 19:56:26 +0000
Message-ID: <425892.patch.9469bea805df@nixpkgs.nixlore.dev>
In-Reply-To: <425892@nixpkgs.nixlore.dev>
References: <425892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425892/commits/9469bea805dffd5d641a12e704dea10031188aea
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 9a1f64215a74..869cb105daab 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -9,7 +9,6 @@
   limesuite,
   libiio,
   libbladeRF,
-  imagemagick,
   makeDesktopItem,
   copyDesktopItems,
   qt5,
@@ -20,14 +19,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "urh";
-  version = "2.9.8";
+  version = "2.9.8-unstable-2025-07-07";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jopohl";
     repo = "urh";
-    tag = "v${version}";
-    hash = "sha256-r3d80dzGwgf5Tuwt1IWGcmNbblwBNKTKKm+GGx1r2HE=";
+    rev = "9061187d326f39de126dd1b8cc943aa33c36ae8d";
+    hash = "sha256-MjgEa33geZ8Icn7H/Zxvux6rMnSOFcMuwG5n/5cwuMI=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +48,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     pyqt5
-    numpy_1
+    numpy
     psutil
     cython
     pyzmq
