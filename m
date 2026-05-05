From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/93] ario: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:09 +0000
Message-ID: <516961.patch.e1774607e7a9@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/e1774607e7a98f85254582eb61ea91b48ac3ca0d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afterglow-cursors-recolored/package.nix | 3 ++-
 pkgs/by-name/ar/ario/package.nix                        | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
index a71f8ebedf6d..00443c93e6b1 100644
--- a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
+++ b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
@@ -66,7 +66,8 @@ let
   };
 in
 
-lib.checkListOfEnum "afterglow-cursors-recolored: theme variants" availableThemeVariants themeVariants
+lib.checkListOfEnum "afterglow-cursors-recolored: theme variants" availableThemeVariants
+  themeVariants
   lib.checkListOfEnum
   "afterglow-cursors-recolored: catppuccin color variants"
   availableColorVariants.Catppuccin
diff --git a/pkgs/by-name/ar/ario/package.nix b/pkgs/by-name/ar/ario/package.nix
index d08fca8aed30..bf4334c4b6be 100644
--- a/pkgs/by-name/ar/ario/package.nix
+++ b/pkgs/by-name/ar/ario/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   version = "1.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/ario-player/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/ario-player/ario-${version}.tar.gz";
     sha256 = "16nhfb3h5pc7flagfdz7xy0iq6kvgy6h4bfpi523i57rxvlfshhl";
   };
 
