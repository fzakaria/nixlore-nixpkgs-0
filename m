From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] gtksourceview5: 5.21.0 -> 5.22.0
Date: Sat, 14 Nov 2026 01:43:12 +0000
Message-ID: <587931.patch.c41d1cabf276@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/c41d1cabf27648eaccf944372103ccd9e246390a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtksourceview/-/compare/5.21.0...5.22.0
---
 pkgs/development/libraries/gtksourceview/5.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
index 2ac477e972da..51dd10e7ebc7 100644
--- a/pkgs/development/libraries/gtksourceview/5.x.nix
+++ b/pkgs/development/libraries/gtksourceview/5.x.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtksourceview";
-  version = "5.21.0";
+  version = "5.22.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtksourceview/${lib.versions.majorMinor finalAttrs.version}/gtksourceview-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZffOnS7Gg8b/myelDZCfOr72X3QtEQEeG4+LhIyt8Pc=";
+    hash = "sha256-PrzjPHgeZVkKRQ7NP/reSA2OMTW1LumW8WINbH3/u/8=";
   };
 
   patches = [
