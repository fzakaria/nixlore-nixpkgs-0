From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-desktopeditors: remove unused inputs
Date: Mon, 02 Nov 2026 21:47:15 +0000
Message-ID: <582425.patch.d3ae3aeb7964@nixpkgs.nixlore.dev>
In-Reply-To: <582425@nixpkgs.nixlore.dev>
References: <582425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582425/commits/d3ae3aeb79643d0ee5069057fcb01de8421d7e71
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation of #582158
---
 .../on/onlyoffice-desktopeditors/package.nix  | 47 -------------------
 1 file changed, 47 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index a5d50980b2ce..446efc6976fd 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -8,27 +8,16 @@
   extraFontPackages ? [ ],
   # Alphabetic ordering below
   alsa-lib,
-  at-spi2-atk,
-  atk,
   autoPatchelfHook,
-  cairo,
   curl,
-  dbus,
-  dconf,
   dpkg,
-  fontconfig,
   gcc-unwrapped,
-  gdk-pixbuf,
-  glib,
   glibc,
-  gsettings-desktop-schemas,
   gst_all_1,
-  gtk3,
   libGL,
   libnotify,
   libpulseaudio,
   libudev0-shim,
-  libdrm,
   makeWrapper,
   libgbm,
   noto-fonts-cjk-sans,
@@ -38,18 +27,7 @@
   qt5,
   wrapGAppsHook3,
   xkeyboard_config,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
   libx11,
-  libxcb,
 }:
 let
 
@@ -110,40 +88,15 @@ let
 
     buildInputs = [
       alsa-lib
-      at-spi2-atk
-      atk
-      cairo
-      dbus
-      dconf
-      fontconfig
-      gdk-pixbuf
-      glib
-      gsettings-desktop-schemas
       gst_all_1.gst-plugins-base
       gst_all_1.gstreamer
-      gtk3
       libnotify
       libpulseaudio
-      libdrm
       nspr
       nss
       libgbm
       qt5.qtbase
       qt5.qtdeclarative
-      qt5.qtsvg
-      qt5.qtwayland
-      libx11
-      libxcb
-      libxcomposite
-      libxcursor
-      libxdamage
-      libxext
-      libxfixes
-      libxi
-      libxrandr
-      libxrender
-      libxscrnsaver
-      libxtst
     ];
 
     dontWrapQtApps = true;
