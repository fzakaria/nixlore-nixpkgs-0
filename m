From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] gtkmm4: 4.22.0 -> 4.23.2
Date: Thu, 03 Sep 2026 11:49:15 +0000
Message-ID: <559510.patch.32c068fe2e1a@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/32c068fe2e1a34990953af5741615786ef5ced1c
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtkmm/-/compare/4.22.0...4.23.2
---
 pkgs/by-name/gt/gtkmm4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtkmm4/package.nix b/pkgs/by-name/gt/gtkmm4/package.nix
index f68769073f25..3f7f4bf5d709 100644
--- a/pkgs/by-name/gt/gtkmm4/package.nix
+++ b/pkgs/by-name/gt/gtkmm4/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtkmm";
-  version = "4.22.0";
+  version = "4.23.2";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor finalAttrs.version}/gtkmm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-LoohtLByX2IOM6ruDNND7RIbUzJ1tjKJZhmxyJ6W3mc=";
+    hash = "sha256-ZWLeB3/XqU6fsSW84mSZtQeIyuJUGwN9TE++I/C+Ek0=";
   };
 
   nativeBuildInputs = [
