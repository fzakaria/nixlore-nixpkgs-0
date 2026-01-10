From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] treewide: rename all references to xorg.libXpresent to libxpresent
Date: Sat, 10 Jan 2026 21:52:34 +0000
Message-ID: <478832.patch.5582e81cbcb3@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/5582e81cbcb30c154da5866952ad4e07511070e8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/lo/looking-glass-client/package.nix | 4 ++--
 pkgs/by-name/me/metacity/package.nix             | 3 ++-
 pkgs/by-name/mp/mpv-unwrapped/package.nix        | 4 ++--
 pkgs/by-name/xf/xfwm4/package.nix                | 4 ++--
 pkgs/desktops/mate/marco/default.nix             | 4 ++--
 5 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 5479b58ae71f..665b9d122566 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -22,7 +22,7 @@
   libXScrnSaver,
   libxinerama,
   libxcursor,
-  libXpresent,
+  libxpresent,
   libxdmcp,
 
   wayland,
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXScrnSaver
     libxinerama
     libxcursor
-    libXpresent
+    libxpresent
     libxext
     libXrandr
     libxdmcp
diff --git a/pkgs/by-name/me/metacity/package.nix b/pkgs/by-name/me/metacity/package.nix
index 436c33fe669c..d4ae3220fbbc 100644
--- a/pkgs/by-name/me/metacity/package.nix
+++ b/pkgs/by-name/me/metacity/package.nix
@@ -8,6 +8,7 @@
   gsettings-desktop-schemas,
   gtk3,
   xorg,
+  libxpresent,
   libxdamage,
   libx11,
   libcanberra-gtk3,
@@ -36,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     xorg.libXres
-    xorg.libXpresent
+    libxpresent
     libxdamage
     libx11
     glib
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 3ebd9879d613..739978a8761c 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libXScrnSaver,
   libxext,
-  libXpresent,
+  libxpresent,
   libXrandr,
   libarchive,
   libass,
@@ -221,7 +221,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libGL
     libXrandr
-    libXpresent
+    libxpresent
     libXScrnSaver
   ]
   ++ lib.optionals zimgSupport [ zimg ]
diff --git a/pkgs/by-name/xf/xfwm4/package.nix b/pkgs/by-name/xf/xfwm4/package.nix
index e3b1342253bd..383d89c15353 100644
--- a/pkgs/by-name/xf/xfwm4/package.nix
+++ b/pkgs/by-name/xf/xfwm4/package.nix
@@ -15,7 +15,7 @@
   libxfce4ui,
   libxfce4util,
   libwnck,
-  libXpresent,
+  libxpresent,
   xfconf,
   gitUpdater,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfce4ui
     libxfce4util
     libwnck
-    libXpresent
+    libxpresent
     xfconf
   ];
 
diff --git a/pkgs/desktops/mate/marco/default.nix b/pkgs/desktops/mate/marco/default.nix
index 1751ce912bda..57fbcb307876 100644
--- a/pkgs/desktops/mate/marco/default.nix
+++ b/pkgs/desktops/mate/marco/default.nix
@@ -9,7 +9,7 @@
   libcanberra-gtk3,
   libgtop,
   libxdamage,
-  libXpresent,
+  libxpresent,
   libXres,
   libstartup_notification,
   zenity,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcanberra-gtk3
     libgtop
     libxdamage
-    libXpresent
+    libxpresent
     libXres
     libstartup_notification
     gtk3
