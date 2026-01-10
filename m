From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] treewide: rename all references to xorg.libxcvt to libxcvt
Date: Sat, 10 Jan 2026 21:51:14 +0000
Message-ID: <478832.patch.bc58c817aa12@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/bc58c817aa12f907b6c31e09d83e47e2c1e5fc3c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/x1/x11docker/package.nix | 3 ++-
 pkgs/kde/plasma/kwin-x11/default.nix  | 4 ++--
 pkgs/kde/plasma/kwin/default.nix      | 4 ++--
 3 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index cbd6ac36c245..01712892df1c 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nx-libs,
   xorg,
+  libxcvt,
   getopt,
   gnugrep,
   gawk,
@@ -51,7 +52,7 @@ stdenv.mkDerivation {
           xorg.xinit
           python3
           jq
-          xorg.libxcvt
+          libxcvt
           wmctrl
           xdotool
           xclip
diff --git a/pkgs/kde/plasma/kwin-x11/default.nix b/pkgs/kde/plasma/kwin-x11/default.nix
index 9573bbecb954..b32ccb04f6d5 100644
--- a/pkgs/kde/plasma/kwin-x11/default.nix
+++ b/pkgs/kde/plasma/kwin-x11/default.nix
@@ -5,7 +5,7 @@
   qtsensors,
   qttools,
   qtwayland,
-  xorg,
+  libxcvt,
   libcanberra,
   libdisplay-info,
   libgbm,
@@ -39,6 +39,6 @@ mkKdeDerivation {
     libcanberra
     libdisplay-info
 
-    xorg.libxcvt
+    libxcvt
   ];
 }
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index c1532a037c8b..841f218df323 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -7,7 +7,7 @@
   qtvirtualkeyboard,
   qtwayland,
   libinput,
-  xorg,
+  libxcvt,
   xwayland,
   libcanberra,
   libdisplay-info,
@@ -65,7 +65,7 @@ mkKdeDerivation {
     libinput
     pipewire
 
-    xorg.libxcvt
+    libxcvt
     # we need to provide this so it knows our xwayland supports new features
     xwayland
   ];
