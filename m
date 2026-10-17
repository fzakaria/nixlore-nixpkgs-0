From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox, dejavu_fonts, freefont_ttf, gyre-fonts, xclip, pavucontrol: add kamadorueda to maintainers
Date: Sat, 17 Oct 2026 21:31:36 +0000
Message-ID: <575407.patch.b83eb6db36dc@nixpkgs.nixlore.dev>
In-Reply-To: <575407@nixpkgs.nixlore.dev>
References: <575407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575407/commits/b83eb6db36dcb974d147eba88d9cba87853e4a1e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/freefont_ttf/package.nix | 2 +-
 pkgs/by-name/gy/gyre-fonts/package.nix   | 2 +-
 pkgs/by-name/pa/pavucontrol/package.nix  | 2 +-
 pkgs/by-name/so/sox/package.nix          | 2 +-
 pkgs/by-name/xc/xclip/package.nix        | 1 +
 pkgs/data/fonts/dejavu-fonts/default.nix | 1 +
 6 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freefont_ttf/package.nix b/pkgs/by-name/fr/freefont_ttf/package.nix
index b1c2494dd70f..5eed42dc7021 100644
--- a/pkgs/by-name/fr/freefont_ttf/package.nix
+++ b/pkgs/by-name/fr/freefont_ttf/package.nix
@@ -32,6 +32,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://www.gnu.org/software/freefont/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
   };
 }
diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
index 7458b0c07486..7e0710ae9566 100644
--- a/pkgs/by-name/gy/gyre-fonts/package.nix
+++ b/pkgs/by-name/gy/gyre-fonts/package.nix
@@ -35,6 +35,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/index_html#Readings";
     license = lib.licenses.lppl13c;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
   };
 })
diff --git a/pkgs/by-name/pa/pavucontrol/package.nix b/pkgs/by-name/pa/pavucontrol/package.nix
index 52c92d887482..17c05b467018 100644
--- a/pkgs/by-name/pa/pavucontrol/package.nix
+++ b/pkgs/by-name/pa/pavucontrol/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       easily control the volume of all clients, sinks, etc.
     '';
     mainProgram = "pavucontrol";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
index b85d62ad34a2..09c12dbb1ba9 100644
--- a/pkgs/by-name/so/sox/package.nix
+++ b/pkgs/by-name/so/sox/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Sample Rate Converter for audio";
     homepage = "https://sox.sourceforge.net/";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     license = if enableAMR then lib.licenses.unfree else lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/xc/xclip/package.nix b/pkgs/by-name/xc/xclip/package.nix
index f4a029bdb750..33a9b1ee6a01 100644
--- a/pkgs/by-name/xc/xclip/package.nix
+++ b/pkgs/by-name/xc/xclip/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to access the X clipboard from a console application";
     homepage = "https://github.com/astrand/xclip";
     license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.all;
     mainProgram = "xclip";
   };
diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix
index f06b8ef86e9c..98d8fe41d10f 100644
--- a/pkgs/data/fonts/dejavu-fonts/default.nix
+++ b/pkgs/data/fonts/dejavu-fonts/default.nix
@@ -26,6 +26,7 @@ let
     # DejaVu changes are in public domain
     # See http://dejavu-fonts.org/wiki/License for details
     license = lib.licenses.free;
+    maintainers = [ lib.maintainers.kamadorueda ];
 
     platforms = lib.platforms.all;
   };
