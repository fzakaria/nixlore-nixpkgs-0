From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quba: 1.5.0 -> 1.5.1
Date: Wed, 19 Aug 2026 02:14:52 +0000
Message-ID: <554150.patch.c49523d8f49e@nixpkgs.nixlore.dev>
In-Reply-To: <554150@nixpkgs.nixlore.dev>
References: <554150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554150/commits/c49523d8f49e3f58fb5cc18f001941080ec6c99a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quba/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quba/package.nix b/pkgs/by-name/qu/quba/package.nix
index 1599c1eb767f..05bd32f69404 100644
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
+    hash = "sha256-MjVsHFt/e2epN+lpYPTpbayT2Pq24mb5Pmf3HWLMqOU=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
@@ -63,7 +63,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}-universal.dmg";
-      hash = "sha256-niuU1zkxNRmCYxzto3g6i6Z3k5KCAgVIVQMgOLZJnSE=";
+      hash = "sha256-dVi4PAOEfIcqgP5ljqvN4X2y4fAuq1p5xDFBUI/YW6I=";
     };
 
     unpackCmd = "7zz x -bd -osource -xr'!*/Applications' -xr'!*com.apple.provenance' $curSrc";
