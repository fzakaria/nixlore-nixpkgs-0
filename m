From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] pdfsam-basic: bump openjfx to 25
Date: Tue, 04 Nov 2025 11:14:03 +0000
Message-ID: <458428.patch.815d123d4f82@nixpkgs.nixlore.dev>
In-Reply-To: <458428@nixpkgs.nixlore.dev>
References: <458428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458428/commits/815d123d4f823906bab2ce007cc5e9b2ca73fd08
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfsam-basic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
index b5c131015efb..20c3e7f262fd 100644
--- a/pkgs/applications/misc/pdfsam-basic/default.nix
+++ b/pkgs/applications/misc/pdfsam-basic/default.nix
@@ -4,7 +4,7 @@
   makeDesktopItem,
   fetchurl,
   temurin-jre-bin-21,
-  javaPackages,
+  openjfx25,
   wrapGAppsHook3,
   dpkg,
   xorg,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
          --set PDFSAM_JAVA_PATH ${temurin-jre-bin-21} \
          --prefix LD_LIBRARY_PATH : ${
            lib.makeLibraryPath [
-             javaPackages.openjfx23 # PDFSam Basic requires JDK 21 and JavaFX 23 https://github.com/torakiki/pdfsam/issues/785#issuecomment-3446564717
+             openjfx25 # PDFSam Basic requires JDK 21 and JavaFX 23 https://github.com/torakiki/pdfsam/issues/785#issuecomment-3446564717
              xorg.libXxf86vm
              xorg.libXtst
              gtk3
