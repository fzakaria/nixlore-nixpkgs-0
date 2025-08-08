From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ansel: sort inputs
Date: Fri, 08 Aug 2025 20:20:09 +0000
Message-ID: <432089.patch.913cca4d0650@nixpkgs.nixlore.dev>
In-Reply-To: <432089@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089/commits/913cca4d065035c23f3e30646f45c20fd74aa0bb
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 90 +++++++++++++++----------------
 1 file changed, 45 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 0b5875953d13..34cad1d4f353 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -1,65 +1,65 @@
 {
-  libsepol,
-  libavif,
   bash,
-  curl,
-  librsvg,
-  libselinux,
-  util-linux,
-  libwebp,
-  libheif,
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libxml2,
   cmake,
+  colord,
+  colord-gtk,
+  curl,
+  dav1d,
+  desktop-file-utils,
   exiftool,
-  openexr,
+  exiv2,
+  fetchFromGitHub,
   glib,
-  python3Packages,
-  perlPackages,
-  lensfun,
-  intltool,
-  pkg-config,
-  desktop-file-utils,
-  libffi,
-  gtk3,
-  libjpeg,
-  pugixml,
-  pcre,
-  pcre2,
-  lcms,
-  sqlite,
-  json-glib,
-  jasper,
-  libsecret,
   gmic,
+  graphicsmagick,
+  gtk3,
   icu,
-  colord,
-  colord-gtk,
+  intltool,
+  isocodes,
+  jasper,
+  json-glib,
+  lcms,
+  lensfun,
+  lib,
   libaom,
+  libavif,
   libdatrie,
-  libsysprof-capture,
   libde265,
-  isocodes,
-  libpsl,
   libepoxy,
-  exiv2,
-  libXtst,
+  libffi,
+  libgcrypt,
+  libgpg-error,
+  libheif,
+  libjpeg,
+  libpsl,
+  librsvg,
+  libsecret,
+  libselinux,
+  libsepol,
+  libsysprof-capture,
   libthai,
-  x265,
+  libwebp,
   libXdmcp,
-  openjpeg,
-  libgpg-error,
   libxkbcommon,
+  libxml2,
+  libXtst,
+  openexr,
+  openjpeg,
   osm-gps-map,
-  wrapGAppsHook3,
+  pcre,
+  pcre2,
+  perlPackages,
+  pkg-config,
+  pugixml,
+  python3Packages,
   rav1e,
-  dav1d,
-  libgcrypt,
-  graphicsmagick,
-  unstableGitUpdater,
   saxon,
+  sqlite,
+  stdenv,
+  unstableGitUpdater,
+  util-linux,
+  wrapGAppsHook3,
+  x265,
 }:
 
 let
