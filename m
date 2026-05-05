From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/93] afterglow-cursors-recolored: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:48 +0000
Message-ID: <516961.patch.371be07146fd@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/371be07146fd17a8196922c63d9706ce6ce79e8a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../af/afterglow-cursors-recolored/package.nix     | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
index 386c6a527eeb..a71f8ebedf6d 100644
--- a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
+++ b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
@@ -10,8 +10,6 @@
 }:
 
 let
-  pname = "afterglow-cursors-recolored";
-
   availableThemeVariants = [
     "Catppuccin"
     "Dracula"
@@ -68,27 +66,27 @@ let
   };
 in
 
-lib.checkListOfEnum "${pname}: theme variants" availableThemeVariants themeVariants
+lib.checkListOfEnum "afterglow-cursors-recolored: theme variants" availableThemeVariants themeVariants
   lib.checkListOfEnum
-  "${pname}: catppuccin color variants"
+  "afterglow-cursors-recolored: catppuccin color variants"
   availableColorVariants.Catppuccin
   catppuccinColorVariants
   lib.checkListOfEnum
-  "${pname}: dracula color variants"
+  "afterglow-cursors-recolored: dracula color variants"
   availableColorVariants.Dracula
   draculaColorVariants
   lib.checkListOfEnum
-  "${pname}: gruvbox color variants"
+  "afterglow-cursors-recolored: gruvbox color variants"
   availableColorVariants.Gruvbox
   gruvboxColorVariants
   lib.checkListOfEnum
-  "${pname}: original color variants"
+  "afterglow-cursors-recolored: original color variants"
   availableColorVariants.Original
   originalColorVariants
 
   stdenvNoCC.mkDerivation
   {
-    inherit pname;
+    pname = "afterglow-cursors-recolored";
     version = "0-unstable-2023-10-04";
 
     src = fetchFromGitHub {
