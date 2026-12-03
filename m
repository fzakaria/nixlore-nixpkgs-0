From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] cosmic-applets: remove obsolete dependencies
Date: Thu, 03 Dec 2026 15:20:56 +0000
Message-ID: <597085.patch.1825b7201516@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085/commits/1825b7201516a8bae46d07341823c6dd3c378f05
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #508830
---
 pkgs/by-name/co/cosmic-applets/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
index 0623ed1ce9a7..c7b7aaf59644 100644
--- a/pkgs/by-name/co/cosmic-applets/package.nix
+++ b/pkgs/by-name/co/cosmic-applets/package.nix
@@ -8,10 +8,7 @@
   pkg-config,
   util-linuxMinimal,
   dbus,
-  glib,
   libinput,
-  pulseaudio,
-  pipewire,
   udev,
   lsof,
   xkeyboard_config,
@@ -41,15 +38,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     util-linuxMinimal
     libcosmicAppHook
-    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
     dbus
-    glib
     libinput
-    pulseaudio
-    pipewire
     udev
     lsof
   ];
