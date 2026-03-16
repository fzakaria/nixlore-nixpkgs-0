From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsflash: 4.2.1 -> 5.0.0
Date: Mon, 16 Mar 2026 16:06:07 +0000
Message-ID: <500441.patch.d882e13e3d0b@nixpkgs.nixlore.dev>
In-Reply-To: <500441@nixpkgs.nixlore.dev>
References: <500441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500441/commits/d882e13e3d0b39f42dcf2f4b4606e6aa123a308c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsflash/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index a33d662d400f..90cac89cbd88 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -14,6 +14,7 @@
   gdk-pixbuf,
   clapper-unwrapped,
   gtk4,
+  gtksourceview5,
   libadwaita,
   libxml2,
   openssl,
@@ -27,18 +28,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newsflash";
-  version = "4.2.1";
+  version = "5.0.0";
 
   src = fetchFromGitLab {
     owner = "news-flash";
     repo = "news_flash_gtk";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-me9/2sA1Thne10+JrSMvicDRxXuevCnM8Tb+kwXzNDI=";
+    hash = "sha256-y03N4Gqc8zmfT/zBQWyQ8Kptmwrw48PpurZCQ6Fxmm8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-cgu1zP85UCb/6gYNcj/khc6u1kSwX0UZ2oIjM2UUBOA=";
+    hash = "sha256-Wij+RPtzaSqT4iwrRdqFjZd8kAfBbOGl4cPgrtBUOFI=";
   };
 
   postPatch = ''
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     clapper-unwrapped
     gtk4
+    gtksourceview5
     libadwaita
     libxml2
     openssl
