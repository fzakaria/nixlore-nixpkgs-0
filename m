From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] gnome-console: 51.rc -> 51.0
Date: Thu, 03 Sep 2026 11:50:05 +0000
Message-ID: <559510.patch.7468c703f5be@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/7468c703f5be6dfc8d6283c3bad045dddacfb407
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/console/-/compare/51.rc...51.0
---
 pkgs/by-name/gn/gnome-console/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-console/package.nix b/pkgs/by-name/gn/gnome-console/package.nix
index aec2f0183244..c30af23f8d14 100644
--- a/pkgs/by-name/gn/gnome-console/package.nix
+++ b/pkgs/by-name/gn/gnome-console/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-console";
-  version = "51.rc";
+  version = "51.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-console/${lib.versions.major finalAttrs.version}/gnome-console-${finalAttrs.version}.tar.xz";
-    hash = "sha256-j3Lg3hfHA0TKhDuJYYpSWf6ThJqeg3FUv41ahGgzPIY=";
+    hash = "sha256-9A0TkDsfBn8MAuCBL3jfjsJdjNEpeU5+Rr1WygwVby8=";
   };
 
   nativeBuildInputs = [
