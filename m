From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] cinnamon-settings-daemon: 6.4.3 -> 6.6.0
Date: Tue, 25 Nov 2025 15:49:51 +0000
Message-ID: <464969.patch.22e57ab3997a@nixpkgs.nixlore.dev>
In-Reply-To: <464969@nixpkgs.nixlore.dev>
References: <464969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464969/commits/22e57ab3997ab7269c3b6f99485fe17dcbf2e291
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-settings-daemon/compare/6.4.3...6.6.0
---
 pkgs/by-name/ci/cinnamon-settings-daemon/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
index ac136d982534..bf945c37a808 100644
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
+++ b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
@@ -8,16 +8,13 @@
   gtk3,
   lcms2,
   libcanberra-gtk3,
-  libgnomekbd,
   libnotify,
-  libxklavier,
   wrapGAppsHook3,
   pkg-config,
   lib,
   stdenv,
   systemd,
   upower,
-  dconf,
   cups,
   polkit,
   librsvg,
@@ -33,13 +30,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-settings-daemon";
-  version = "6.4.3";
+  version = "6.6.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-settings-daemon";
     tag = version;
-    hash = "sha256-L7+OgymYoYBdprw66RW8tiGA7XGWjTBpDpXhli8Fjoo=";
+    hash = "sha256-Ho7L4BqLJ0Vz9+ZijZ8ZhQr1NJmGVf8JWtUpplx1JF0=";
   };
 
   patches = [
@@ -54,12 +51,9 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     lcms2
     libcanberra-gtk3
-    libgnomekbd
     libnotify
-    libxklavier
     systemd
     upower
-    dconf
     cups
     polkit
     librsvg
@@ -67,7 +61,6 @@ stdenv.mkDerivation rec {
     xorg.libXext
     xorg.libX11
     xorg.libXi
-    xorg.libXfixes
     fontconfig
     nss
     libgudev
