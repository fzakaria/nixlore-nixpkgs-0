From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] epiphany: 51.1 -> 51.2
Date: Sat, 14 Nov 2026 01:43:22 +0000
Message-ID: <587931.patch.7afa36d1542c@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/7afa36d1542cb8abf777456373e9267ecffbbcc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/epiphany/-/compare/51.1...51.2

This fixes the following security issues:

CVE-2026-115683
https://github.com/NixOS/nixpkgs/issues/581364
https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2978

CVE-2026-118598
https://github.com/NixOS/nixpkgs/issues/581716
https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2976

CVE-2026-118599
https://github.com/NixOS/nixpkgs/issues/581717
https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2988
---
 pkgs/by-name/ep/epiphany/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 1f37f98848bf..6c49764883ec 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -40,11 +40,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epiphany";
-  version = "51.1";
+  version = "51.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/epiphany/${lib.versions.major finalAttrs.version}/epiphany-${finalAttrs.version}.tar.xz";
-    hash = "sha256-vrk7O4a3YwkqEXW25QV4m3YTBxwNwa1WysGXn+h56d0=";
+    hash = "sha256-5F2TSD1ivusms2s5/i+MtVEf/m3czH/t/1Wx48wKXDA=";
   };
 
   nativeBuildInputs = [
