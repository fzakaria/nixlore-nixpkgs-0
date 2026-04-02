From: "Glen Ernstrom" <otterbrain@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-weather: 49.0 -> 50.0
Date: Thu, 02 Apr 2026 21:50:23 +0000
Message-ID: <506137.patch.fac5ca029f0d@nixpkgs.nixlore.dev>
In-Reply-To: <506137@nixpkgs.nixlore.dev>
References: <506137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506137/commits/fac5ca029f0d85a9e88a70ca189aeeeea9fc7658
X-GitHub-Login: glenernstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-weather/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
index ba30db8e9b91..9c50e95c9577 100644
--- a/pkgs/by-name/gn/gnome-weather/package.nix
+++ b/pkgs/by-name/gn/gnome-weather/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-weather";
-  version = "49.0";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-weather/${lib.versions.major finalAttrs.version}/gnome-weather-${finalAttrs.version}.tar.xz";
-    hash = "sha256-7h92uF66nbDI1cAgQanYXs3SKrtexrs/8yIlkpwPzl8=";
+    hash = "sha256-V951eGBfkfmrQAVRznc423UFvIj0KjPHDOenAWf9tRM=";
   };
 
   nativeBuildInputs = [
