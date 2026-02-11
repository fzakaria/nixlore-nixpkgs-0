From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_fractal:_libglycin_=E2=86=92_buildPackages?=
Date: Wed, 11 Feb 2026 22:22:53 +0000
Message-ID: <489561.patch.76c87fee6704@nixpkgs.nixlore.dev>
In-Reply-To: <489561@nixpkgs.nixlore.dev>
References: <489561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489561/commits/76c87fee6704a63d32e604d338bd7274cd1fc72d
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fractal/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 2aae752c96e6..be799a2eb5a9 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -27,6 +27,7 @@
   xdg-desktop-portal,
   libseccomp,
   libglycin,
+  buildPackages,
   glycin-loaders,
   libwebp,
 }:
@@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     grass-sass
     gtk4
-    libglycin.patchVendorHook
+    buildPackages.libglycin.patchVendorHook
     meson
     ninja
     pkg-config
