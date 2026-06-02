From: "puttaalu" <ashik@inflo.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] update package descriptions for each font
Date: Tue, 02 Jun 2026 19:25:06 +0000
Message-ID: <527265.patch.e61d39e93fcd@nixpkgs.nixlore.dev>
In-Reply-To: <527265@nixpkgs.nixlore.dev>
References: <527265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527265/commits/e61d39e93fcd9de2940d60711d2844d28133628a
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix      | 2 +-
 pkgs/by-name/fo/font-smc-chilanka/package.nix           | 2 +-
 pkgs/by-name/fo/font-smc-dyuthi/package.nix             | 2 +-
 pkgs/by-name/fo/font-smc-gayathri/package.nix           | 2 +-
 pkgs/by-name/fo/font-smc-karumbi/package.nix            | 2 +-
 pkgs/by-name/fo/font-smc-keraleeyam/package.nix         | 2 +-
 pkgs/by-name/fo/font-smc-malini/package.nix             | 2 +-
 pkgs/by-name/fo/font-smc-manjari/package.nix            | 2 +-
 pkgs/by-name/fo/font-smc-meera/package.nix              | 2 +-
 pkgs/by-name/fo/font-smc-nupuram/package.nix            | 2 +-
 pkgs/by-name/fo/font-smc-rachana/package.nix            | 2 +-
 pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix | 2 +-
 pkgs/by-name/fo/font-smc-suruma/package.nix             | 2 +-
 pkgs/by-name/fo/font-smc-uroob/package.nix              | 2 +-
 14 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix b/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
index e1181cf27214..ec5cc96ebb87 100644
--- a/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
+++ b/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Calligraphic-style Malayalam typeface by SMC";
+    description = "A traditional style Malayalam font, designed by Kevin Siji. Maintaines by SMC";
     homepage = "https://smc.org.in/fonts/anjalioldlipi";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-chilanka/package.nix b/pkgs/by-name/fo/font-smc-chilanka/package.nix
index 2d8d9ea580a6..56d460a1ddf1 100644
--- a/pkgs/by-name/fo/font-smc-chilanka/package.nix
+++ b/pkgs/by-name/fo/font-smc-chilanka/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Casual handwriting-style Malayalam typeface by SMC";
+    description = "Chilanka is Malayalam handwriting style font designed by Santhosh Thottingal. It follows the common style one can see in everyday handwriting of Malayalam. It has a comprehensive Malayalam glyph set that contains most of the unique Malayalam conjuncts. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/chilanka";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-dyuthi/package.nix b/pkgs/by-name/fo/font-smc-dyuthi/package.nix
index 83a9a9936861..9270e07fb64d 100644
--- a/pkgs/by-name/fo/font-smc-dyuthi/package.nix
+++ b/pkgs/by-name/fo/font-smc-dyuthi/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Malayalam typeface for general use by SMC";
+    description = "Dyuthi is the first decorative Unicode font for Malayalam, designed by Hiran Venugopalan. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/dyuthi";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-gayathri/package.nix b/pkgs/by-name/fo/font-smc-gayathri/package.nix
index 21d5fc584e85..73cffaa8ca6b 100644
--- a/pkgs/by-name/fo/font-smc-gayathri/package.nix
+++ b/pkgs/by-name/fo/font-smc-gayathri/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Thin Malayalam typeface with regular and bold styles by SMC";
+    description = "A gentle and modern Malayalam display typeface. Available in three weights, Gayathri is best suited for headlines, posters, titles and captions. Unicode compliant and libre licensed. Designed by Binoy Dominic. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/gayathri";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-karumbi/package.nix b/pkgs/by-name/fo/font-smc-karumbi/package.nix
index e9aa4679326c..b64fb3af34bf 100644
--- a/pkgs/by-name/fo/font-smc-karumbi/package.nix
+++ b/pkgs/by-name/fo/font-smc-karumbi/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Rounded Malayalam typeface by SMC";
+    description = "The Karumbi opentype font, is a Malayalam traditional script font designed by Kevin Siji. The characters are literally written directly into a computer by Kevin Siji using a tablet pen. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/karumbi";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-keraleeyam/package.nix b/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
index 90ae882f66ed..d1df0944eb33 100644
--- a/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
+++ b/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Traditional-style Malayalam typeface by SMC";
+    description = "Traditional-style Malayalam typeface designed by K H Hussain. This is the last version maintained by SMC";
     homepage = "https://smc.org.in/fonts/keraleeyam";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-malini/package.nix b/pkgs/by-name/fo/font-smc-malini/package.nix
index 57121a0a701e..be922a2666bf 100644
--- a/pkgs/by-name/fo/font-smc-malini/package.nix
+++ b/pkgs/by-name/fo/font-smc-malini/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Malayalam serif typeface by SMC";
+    description = "Malini is a variable typeface designed for reading — long-form Malayalam text set at body sizes, where clarity and typographic color matter most. The name means garland. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/malini";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-manjari/package.nix b/pkgs/by-name/fo/font-smc-manjari/package.nix
index c4eae065be23..db29735f0cae 100644
--- a/pkgs/by-name/fo/font-smc-manjari/package.nix
+++ b/pkgs/by-name/fo/font-smc-manjari/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Elegant Malayalam typeface with thin, regular, and bold styles by SMC";
+    description = "This is a multipurpose font suitable for body and titles. This font is available in regular, bold, thin style variants. The glyph shapes follow a spiral theme, true to the beautiful curves of Malayalam. The glyphs are equal width with rounded terminals. The font has comprehensive glyph set including all widely used ligatures. Designed by Santhosh Thottingal. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/manjari";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-meera/package.nix b/pkgs/by-name/fo/font-smc-meera/package.nix
index ba7f9cb4edac..dbd7fee74aec 100644
--- a/pkgs/by-name/fo/font-smc-meera/package.nix
+++ b/pkgs/by-name/fo/font-smc-meera/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Malayalam typeface for body text by SMC";
+    description = "Meera font is a Malayalam font designed by Hussain K H and maintained by Swathanthra Malayalam Computing project. This is a comprehensive Malayalam font with 1000+ glyphs for all common Malayalam ligatures. Malayalam typeface for body text by SMC";
     homepage = "https://smc.org.in/fonts/meera";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-nupuram/package.nix b/pkgs/by-name/fo/font-smc-nupuram/package.nix
index 36f248cbd694..efb450889e06 100644
--- a/pkgs/by-name/fo/font-smc-nupuram/package.nix
+++ b/pkgs/by-name/fo/font-smc-nupuram/package.nix
@@ -48,7 +48,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Malayalam variable typeface with decorative variants by SMC";
+    description = "Nupuram is a Malayalam variable typeface inspired by the early Malayalam movie title designs of the 1960s–70s, particularly the work of title designer S. Appukkuttan Nair. This is a superfamily of related typefaces. Designed by Santhosh Thottingal. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/nupuram";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-rachana/package.nix b/pkgs/by-name/fo/font-smc-rachana/package.nix
index 7039e68a9b28..894fe02eb3bc 100644
--- a/pkgs/by-name/fo/font-smc-rachana/package.nix
+++ b/pkgs/by-name/fo/font-smc-rachana/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Traditional orthographic Malayalam typeface by SMC";
+    description = "Rachana is one of the first traditional orthographic Malayalam unicode typefaces and is still widely popular. Designed by K H Hussain. This is the last version maintained by SMC.";
     homepage = "https://smc.org.in/fonts/rachana";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
index ed13bf3946c2..bc1548e5ec81 100644
--- a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
+++ b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Malayalam sans-serif typeface by SMC";
+    description = "A collaborative effort of Hussain K H, Prof. R. K. Joshi (TypeFont Design Director), Mr. Rajith Kumar K. M. (TypeFont Designer), assisted by Mr. Nirmal Biswas, Ms. Jui Mhatre and Ms. Supriya Kharkar at C-DAC Mumbai. This is the last version maintained by SMC";
     homepage = "https://smc.org.in/fonts/raghumalayalamsans";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-suruma/package.nix b/pkgs/by-name/fo/font-smc-suruma/package.nix
index 37c5b1be26cb..ebca6d78f0cd 100644
--- a/pkgs/by-name/fo/font-smc-suruma/package.nix
+++ b/pkgs/by-name/fo/font-smc-suruma/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Malayalam typeface for body text by SMC";
+    description = "Suruma is a traditional orthography font designed by Suresh P. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/suruma";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fo/font-smc-uroob/package.nix b/pkgs/by-name/fo/font-smc-uroob/package.nix
index 9571019cc626..d25ecbe0b97c 100644
--- a/pkgs/by-name/fo/font-smc-uroob/package.nix
+++ b/pkgs/by-name/fo/font-smc-uroob/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Stylistic Malayalam typeface by SMC";
+    description = "Uroob is Malayalam heading style font designed by Hussain K H. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/uroob";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
