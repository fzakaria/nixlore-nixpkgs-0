From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] gnome-clocks: 51.rc -> 51.0
Date: Thu, 03 Sep 2026 11:50:03 +0000
Message-ID: <559510.patch.143d6d37af98@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/143d6d37af98848937797d1bee858d0c7880bad5
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-clocks/-/compare/51.rc...51.0
---
 pkgs/by-name/gn/gnome-clocks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-clocks/package.nix b/pkgs/by-name/gn/gnome-clocks/package.nix
index 01488396cd32..0eac44b7cf23 100644
--- a/pkgs/by-name/gn/gnome-clocks/package.nix
+++ b/pkgs/by-name/gn/gnome-clocks/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-clocks";
-  version = "51.rc";
+  version = "51.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-clocks/${lib.versions.major finalAttrs.version}/gnome-clocks-${finalAttrs.version}.tar.xz";
-    hash = "sha256-p1hO2gQ9zIWxfuy5a5+0J1r00AAbfx1K8qKzUr1eIeU=";
+    hash = "sha256-S9+cBIGoMDfaHQ+ibSwsaoDLc2RY/Rj94UrK95JIdMY=";
   };
 
   nativeBuildInputs = [
