From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce4-settings: remove obsolete configure flags
Date: Mon, 13 Apr 2026 19:58:58 +0000
Message-ID: <509698.patch.0c06723b6510@nixpkgs.nixlore.dev>
In-Reply-To: <509698@nixpkgs.nixlore.dev>
References: <509698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509698/commits/0c06723b65109faf8b0e6eee10fe4c7226683fa2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes "WARNING: unrecognized options: --enable-maintainer-mode, --enable-pluggable-dialogs"
---
 pkgs/by-name/xf/xfce4-settings/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-settings/package.nix b/pkgs/by-name/xf/xfce4-settings/package.nix
index dba22d99d135..4c19a9050f9e 100644
--- a/pkgs/by-name/xf/xfce4-settings/package.nix
+++ b/pkgs/by-name/xf/xfce4-settings/package.nix
@@ -83,8 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   configureFlags = [
-    "--enable-maintainer-mode"
-    "--enable-pluggable-dialogs"
     "--enable-sound-settings"
     (lib.enableFeature withXrandr "xrandr")
   ]
