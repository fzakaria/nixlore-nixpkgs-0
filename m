From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] gnome-disk-utility: lexicographically sort dependencies
Date: Fri, 22 Aug 2025 22:43:47 +0000
Message-ID: <436007.patch.fa73d759265c@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/fa73d759265c26512d35e64177b0e17356e03788
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gn/gnome-disk-utility/package.nix | 64 +++++++++----------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-disk-utility/package.nix b/pkgs/by-name/gn/gnome-disk-utility/package.nix
index 6a61d64e49f6..34a73d1d48bd 100644
--- a/pkgs/by-name/gn/gnome-disk-utility/package.nix
+++ b/pkgs/by-name/gn/gnome-disk-utility/package.nix
@@ -1,31 +1,31 @@
 {
   lib,
   stdenv,
-  gettext,
   fetchurl,
-  pkg-config,
-  udisks2,
-  libhandy,
-  libsecret,
-  libdvdread,
-  meson,
-  ninja,
-  gtk3,
+  adwaita-icon-theme,
+  desktop-file-utils,
+  docbook-xsl-nons,
+  gettext,
   glib,
-  wrapGAppsHook3,
-  libnotify,
-  itstool,
   gnome,
   gnome-settings-daemon,
-  adwaita-icon-theme,
-  libxml2,
   gsettings-desktop-schemas,
+  gtk3,
+  itstool,
   libcanberra-gtk3,
-  libxslt,
-  docbook-xsl-nons,
-  desktop-file-utils,
+  libdvdread,
+  libhandy,
+  libnotify,
   libpwquality,
+  libsecret,
+  libxml2,
+  libxslt,
+  meson,
+  ninja,
+  pkg-config,
   systemd,
+  udisks2,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
@@ -38,32 +38,32 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
+    desktop-file-utils
+    docbook-xsl-nons
     gettext
     itstool
+    libxml2
     libxslt
-    docbook-xsl-nons
-    desktop-file-utils
+    meson
+    ninja
+    pkg-config
     wrapGAppsHook3
-    libxml2
   ];
 
   buildInputs = [
-    gtk3
+    adwaita-icon-theme
     glib
+    gnome-settings-daemon
+    gsettings-desktop-schemas
+    gtk3
+    libcanberra-gtk3
+    libdvdread
     libhandy
-    libsecret
-    libpwquality
     libnotify
-    libdvdread
-    libcanberra-gtk3
-    udisks2
-    adwaita-icon-theme
+    libpwquality
+    libsecret
     systemd
-    gnome-settings-daemon
-    gsettings-desktop-schemas
+    udisks2
   ];
 
   passthru = {
