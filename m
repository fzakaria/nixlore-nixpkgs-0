From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: 4.24.0 -> 4.24.1
Date: Fri, 06 Nov 2026 16:04:48 +0000
Message-ID: <584074.patch.ae5b66371f13@nixpkgs.nixlore.dev>
In-Reply-To: <584074@nixpkgs.nixlore.dev>
References: <584074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584074/commits/ae5b66371f137a3a901c35b8565f615a9df1ec08
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk/-/compare/4.24.0...4.24.1
---
 pkgs/by-name/gt/gtk4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index 57032714ce70..0b4f83ffaad9 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -75,7 +75,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk4";
-  version = "4.24.0";
+  version = "4.24.1";
 
   outputs = [
     "out"
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KLpKwcBPhurAm3mhY8sWOkwrVEQtn37MwEZ5BipYEEQ=";
+    hash = "sha256-6Yq+cg4WEpyMD1B2He4KLpriR4BV4xAY9s+Xf89lE+k=";
   };
 
   depsBuildBuild = [
