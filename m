From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quba: 1.5.0 -> 1.5.1
Date: Mon, 04 May 2026 23:04:40 +0000
Message-ID: <516670.patch.ae489b884103@nixpkgs.nixlore.dev>
In-Reply-To: <516670@nixpkgs.nixlore.dev>
References: <516670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516670/commits/ae489b884103a30707a93a8bf65943bf70c65b05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quba/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quba/package.nix b/pkgs/by-name/qu/quba/package.nix
index 1599c1eb767f..65ed6817089e 100644
--- a/pkgs/by-name/qu/quba/package.nix
+++ b/pkgs/by-name/qu/quba/package.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "quba";
-  version = "1.5.0";
+  version = "1.5.1";
 
   passthru.updateScript = writeShellScript "update-quiet" ''
     ${lib.getExe nix-update} --system=x86_64-linux quba
@@ -31,7 +31,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}.AppImage";
-    hash = "sha256-xB1r8DNFOFQQx+MeGC1mWhf7PuMavM7DyYRBlEjAZ8k=";
+    hash = "sha256-YBsmFc0xQnTYk+vBp6ARf4Ykou8UBq8k//xaXRgdze0=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
@@ -63,7 +63,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}-universal.dmg";
-      hash = "sha256-niuU1zkxNRmCYxzto3g6i6Z3k5KCAgVIVQMgOLZJnSE=";
+      hash = "sha256-dVi4PAOEfIcqgP5ljqvN4X2y4fAuq1p5xDFBUI/YW6I=";
     };
 
     unpackCmd = "7zz x -bd -osource -xr'!*/Applications' -xr'!*com.apple.provenance' $curSrc";
