From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] various: rename references from libXres to libxres
Date: Thu, 05 Feb 2026 21:16:15 +0000
Message-ID: <487427.patch.5b159539b59d@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/5b159539b59d641d465d720fa3d36ac1d73c82d4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/wi/windowmaker/package.nix        | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix           | 4 ++--
 pkgs/desktops/mate/marco/default.nix           | 4 ++--
 pkgs/development/libraries/libwnck/default.nix | 4 ++--
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 706b21f4891e..3787e2d0c9e0 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -13,7 +13,7 @@
   libxmu,
   libxpm,
   libxrandr,
-  libXres,
+  libxres,
   libexif,
   libjpeg,
   libpng,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxmu
     libxpm
     libxrandr
-    libXres
+    libxres
     libexif
     libjpeg
     libpng
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 8f50575de852..3e37a145a37d 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -21,7 +21,7 @@
   libxmu,
   libxpm,
   libxrender,
-  libXres,
+  libxres,
   libXt,
   libdrm,
   libtirpc,
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     libxmu
     libxpm
     libxrender
-    libXres
+    libxres
     libXt
     libdrm
     libtirpc
diff --git a/pkgs/desktops/mate/marco/default.nix b/pkgs/desktops/mate/marco/default.nix
index 6da9d9ef87a1..296c681f6282 100644
--- a/pkgs/desktops/mate/marco/default.nix
+++ b/pkgs/desktops/mate/marco/default.nix
@@ -13,7 +13,7 @@
   libgtop,
   libxdamage,
   libxpresent,
-  libXres,
+  libxres,
   libstartup_notification,
   zenity,
   glib,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgtop
     libxdamage
     libxpresent
-    libXres
+    libxres
     libstartup_notification
     gtk3
     zenity
diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
index 8a246a8ac033..dbb478e62aba 100644
--- a/pkgs/development/libraries/libwnck/default.nix
+++ b/pkgs/development/libraries/libwnck/default.nix
@@ -14,7 +14,7 @@
   gtk3,
   pango,
   cairo,
-  libXres,
+  libxres,
   libxi,
   libstartup_notification,
   gettext,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libstartup_notification
     pango
     cairo
-    libXres
+    libxres
     libxi
   ];
 
