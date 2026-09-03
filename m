From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] loupe: 50.0 -> 51.rc
Date: Thu, 03 Sep 2026 11:49:27 +0000
Message-ID: <559510.patch.33eebae3a64a@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/33eebae3a64aa802b058b6c9136f70ba1b632268
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/loupe/-/compare/50.0...51.rc
---
 pkgs/by-name/lo/loupe/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lo/loupe/package.nix b/pkgs/by-name/lo/loupe/package.nix
index c5befdebb201..1597f6b51695 100644
--- a/pkgs/by-name/lo/loupe/package.nix
+++ b/pkgs/by-name/lo/loupe/package.nix
@@ -11,7 +11,6 @@
   rustc,
   wrapGAppsHook4,
   gtk4,
-  lcms2,
   libadwaita,
   libgweather,
   libseccomp,
@@ -25,16 +24,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "loupe";
-  version = "50.0";
+  version = "51.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/loupe/${lib.versions.major finalAttrs.version}/loupe-${finalAttrs.version}.tar.xz";
-    hash = "sha256-euT7rl4ZMWqmQMVvgNxaeRRIpi3Y8P8G4ppYutgTqZQ=";
+    hash = "sha256-ZsKovxptUtNT/42JnRvoXfM/Hsgj6gomFGlU8GfGkOM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-I4z5qjX10AUuwk+JdX/1ZU0uCAVPQj8HkEc+n9aMczE=";
+    hash = "sha256-7YBCpFIYqyG0LcKv4+J1oJmbbE64L5SxJc9dItcy3mw=";
   };
 
   postPatch = ''
@@ -60,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     libglycin.setupHook
     glycin-loaders
     gtk4
-    lcms2
     libadwaita
     libgweather
     libseccomp
