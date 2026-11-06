From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] gnome-calculator: 51.0 -> 51.1
Date: Fri, 06 Nov 2026 18:25:12 +0000
Message-ID: <584116.patch.53e056e90974@nixpkgs.nixlore.dev>
In-Reply-To: <584116@nixpkgs.nixlore.dev>
References: <584116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584116/commits/53e056e90974e746d9cc6006b3faf40bce72ad99
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-calculator/-/compare/51.0...51.1
---
 pkgs/by-name/gn/gnome-calculator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-calculator/package.nix b/pkgs/by-name/gn/gnome-calculator/package.nix
index 2e612c99f09d..230af8ed12ff 100644
--- a/pkgs/by-name/gn/gnome-calculator/package.nix
+++ b/pkgs/by-name/gn/gnome-calculator/package.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-calculator";
-  version = "51.0";
+  version = "51.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-calculator/${lib.versions.major finalAttrs.version}/gnome-calculator-${finalAttrs.version}.tar.xz";
-    hash = "sha256-W/tMU+7GH+tsA/r4UhiATodBPstkfgj95jeb8rGDkZA=";
+    hash = "sha256-A+31lyrcAgt+hyIzyrpC91nph5/EuW8BRYDxNhecT6A=";
   };
 
   nativeBuildInputs = [
