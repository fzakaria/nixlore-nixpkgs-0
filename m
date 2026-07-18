From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_glib:_2.88.1_=E2=86=92_2.88.3?=
Date: Sat, 18 Jul 2026 19:17:58 +0000
Message-ID: <543299.patch.8f4fcbf26bda@nixpkgs.nixlore.dev>
In-Reply-To: <543299@nixpkgs.nixlore.dev>
References: <543299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543299/commits/8f4fcbf26bdaed9c7673cb8646c0ea7c2fd356be
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glib/-/compare/2.88.1...2.88.2
https://gitlab.gnome.org/GNOME/glib/-/compare/2.88.2...2.88.3
---
 pkgs/by-name/gl/glib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index bda3d4a4a09c..2327e6be33fd 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -84,7 +84,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glib";
-  version = "2.88.1";
+  version = "2.88.3";
 
   outputs = [
     "bin"
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib/${lib.versions.majorMinor finalAttrs.version}/glib-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UauATFb26rPlBFx3TRKQrF5Mkj1Pmj2OMxI77kXBhA4=";
+    hash = "sha256-qyTSTmmN+h5Ai3vNtQj0qvyQYYWouM5y/febu9ybODs=";
   };
 
   patches =
