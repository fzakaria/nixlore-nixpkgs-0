From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-settings: remove obsolete util-linux input
Date: Wed, 26 Nov 2025 13:51:26 +0000
Message-ID: <465268.patch.e5185652599f@nixpkgs.nixlore.dev>
In-Reply-To: <465268@nixpkgs.nixlore.dev>
References: <465268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465268/commits/e5185652599f3033abe7fdd678a52083322b1530
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused since beta 2.

Link: https://github.com/pop-os/cosmic-settings/commit/79ae68662bdbdcd44498e32664366f41736617f3
---
 pkgs/by-name/co/cosmic-settings/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index ef27d12bc7bd..959d47d7f9b5 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -15,7 +15,6 @@
   pipewire,
   pulseaudio,
   udev,
-  util-linux,
   cosmic-randr,
   xkeyboard_config,
   nix-update-script,
@@ -46,7 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libcosmicAppHook'
     pkg-config
     rustPlatform.bindgenHook
-    util-linux
   ];
 
   buildInputs = [
