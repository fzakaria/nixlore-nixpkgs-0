From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] cosmic-player: remove obsolete dependencies
Date: Thu, 03 Dec 2026 15:21:00 +0000
Message-ID: <597085.patch.9a65503dab1a@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085/commits/9a65503dab1aa9bb653eedea8cf006c325fdc882
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-player/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 921dfcc6613f..e13bd2a39970 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -10,12 +10,8 @@
   libcosmicAppHook,
   just,
   pkg-config,
-  alsa-lib,
-  ffmpeg,
   glib,
   gst_all_1,
-  libglvnd,
-  libgbm,
   nix-update-script,
   nixosTests,
 }:
@@ -43,19 +39,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     just
     pkg-config
     libcosmicAppHook
-    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
-    alsa-lib
-    ffmpeg
     glib
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
-    libgbm
-    libglvnd
   ];
 
   dontUseJustBuild = true;
