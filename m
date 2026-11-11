From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fuse-emulator, libspectrum: 1.9.1 -> 1.10.1, 1.6.3 -> 1.8.0
Date: Wed, 11 Nov 2026 18:40:08 +0000
Message-ID: <586850.patch.5c56183d5c63@nixpkgs.nixlore.dev>
In-Reply-To: <586850@nixpkgs.nixlore.dev>
References: <586850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586850/commits/5c56183d5c63fb6f66ccd914ffdfdd9235a895f9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceforge.net/p/fuse-emulator/fuse/ci/fuse-1.10.1/tree/ChangeLog
https://sourceforge.net/p/fuse-emulator/libspectrum/ci/libspectrum-1.8.0/tree/ChangeLog
---
 pkgs/by-name/fu/fuse-emulator/package.nix | 8 ++++----
 pkgs/by-name/li/libspectrum/package.nix   | 6 ++----
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fu/fuse-emulator/package.nix b/pkgs/by-name/fu/fuse-emulator/package.nix
index 34cc9dcc6ee6..15f039b7015d 100644
--- a/pkgs/by-name/fu/fuse-emulator/package.nix
+++ b/pkgs/by-name/fu/fuse-emulator/package.nix
@@ -5,7 +5,7 @@
   perl,
   pkg-config,
   wrapGAppsHook3,
-  SDL,
+  SDL2,
   bzip2,
   glib,
   gtk3,
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuse-emulator";
-  version = "1.9.1";
+  version = "1.10.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/fuse-emulator/fuse-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WBW0IlbU3ShYHVnzzuwz/Nc2t6aK/gMrHmW6cU+1VkI=";
+    hash = "sha256-9XzTDxW6xvt6hzsO5AbrABRhdpH2ZcqgHQAWJLSVPpc=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL
+    SDL2
     bzip2
     glib
     gtk3
diff --git a/pkgs/by-name/li/libspectrum/package.nix b/pkgs/by-name/li/libspectrum/package.nix
index b58693beae4c..6172c6f23523 100644
--- a/pkgs/by-name/li/libspectrum/package.nix
+++ b/pkgs/by-name/li/libspectrum/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   perl,
   pkg-config,
-  audiofile,
   bzip2,
   glib,
   libgcrypt,
@@ -13,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspectrum";
-  version = "1.6.3";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/fuse-emulator/libspectrum-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-+kpeaMGrWGDc35n1SG7mMTmV2+MOhBYOn2mdD423fXY=";
+    sha256 = "sha256-OjMi+QbwVJhxY8LpcHFgt82jAu5G1kERx8tuwzrcnQQ=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    audiofile
     bzip2
     glib
     libgcrypt
