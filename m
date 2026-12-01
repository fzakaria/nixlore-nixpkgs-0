From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib-networking: 2.90.0 -> 2.90.1
Date: Tue, 01 Dec 2026 13:40:46 +0000
Message-ID: <596109.patch.35ff8dbf5659@nixpkgs.nixlore.dev>
In-Reply-To: <596109@nixpkgs.nixlore.dev>
References: <596109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596109/commits/35ff8dbf5659941d89df200c8eeecaede70a1fe0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glib-networking/-/compare/2.90.0...2.90.1

This fixes the following security issues:

CVE-2026-103963
https://github.com/NixOS/nixpkgs/issues/581362
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/234

CVE-2026-112963
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/235

CVE-2026-113622
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/238

CVE-2026-113623
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/239

CVE-2026-113624
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/236

(cherry picked from commit 8d08ee398528d7f46de0253fe4f664849a37f803)
---
 pkgs/by-name/gl/glib-networking/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glib-networking/package.nix b/pkgs/by-name/gl/glib-networking/package.nix
index d2b97c7448c3..6f681de65fd3 100644
--- a/pkgs/by-name/gl/glib-networking/package.nix
+++ b/pkgs/by-name/gl/glib-networking/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glib-networking";
-  version = "2.90.0";
+  version = "2.90.1";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib-networking/${lib.versions.majorMinor finalAttrs.version}/glib-networking-${finalAttrs.version}.tar.xz";
-    hash = "sha256-g6dePZw2tm7obTKBwvyZeBYQGWilEmujIrKsuadN2MA=";
+    hash = "sha256-6pVjZZAJg1WgXjAnV526GpqVCwXkVrJIjqA9guS2wYo=";
   };
 
   patches = [
