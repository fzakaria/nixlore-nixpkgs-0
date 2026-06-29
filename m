From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove ftrvxmtrx
Date: Mon, 29 Jun 2026 10:59:42 +0000
Message-ID: <536613.patch.dbfed0fa8c1e@nixpkgs.nixlore.dev>
In-Reply-To: <536613@nixpkgs.nixlore.dev>
References: <536613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536613/commits/dbfed0fa8c1ef10365e1595fc5bdefa779a13cb0
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 6 ------
 pkgs/applications/audio/mpg123/default.nix             | 2 +-
 pkgs/by-name/al/alock/package.nix                      | 1 -
 pkgs/by-name/fl/fldigi/package.nix                     | 1 -
 pkgs/by-name/op/openal-soft/package.nix                | 2 +-
 pkgs/by-name/pc/pcalc/package.nix                      | 2 +-
 pkgs/by-name/sc/schismtracker/package.nix              | 2 +-
 pkgs/by-name/sp/spotify/linux.nix                      | 1 -
 pkgs/by-name/un/uni-vga/package.nix                    | 2 +-
 pkgs/by-name/ut/utf8proc/package.nix                   | 1 -
 pkgs/desktops/enlightenment/econnman/default.nix       | 1 -
 pkgs/desktops/enlightenment/efl/default.nix            | 1 -
 pkgs/desktops/enlightenment/enlightenment/default.nix  | 1 -
 pkgs/desktops/enlightenment/rage/default.nix           | 1 -
 pkgs/desktops/enlightenment/terminology/default.nix    | 1 -
 pkgs/development/python-modules/python-efl/default.nix | 1 -
 pkgs/tools/system/plan9port/default.nix                | 1 -
 17 files changed, 5 insertions(+), 22 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fe6dd76cbfa3..c5c004531839 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9542,12 +9542,6 @@
     name = "Fritz Stracke";
     keys = [ { fingerprint = "7A9D 6DB2 0C5A AA55 7838  EEE6 B8CA 2D9A D8F0 506F"; } ];
   };
-  ftrvxmtrx = {
-    email = "ftrvxmtrx@gmail.com";
-    github = "ftrvxmtrx";
-    githubId = 248148;
-    name = "Sigrid Solveig Haflínudóttir";
-  };
   ftsimas = {
     name = "Filippos Tsimas";
     email = "filippos.tsimas@outlook.com";
diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
index df13df07a978..a3c5db1c4207 100644
--- a/pkgs/applications/audio/mpg123/default.nix
+++ b/pkgs/applications/audio/mpg123/default.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fast console MPEG Audio Player and decoder library";
     homepage = "https://mpg123.org";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/al/alock/package.nix b/pkgs/by-name/al/alock/package.nix
index 960db2976c65..6b5b1b490efd 100644
--- a/pkgs/by-name/al/alock/package.nix
+++ b/pkgs/by-name/al/alock/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      ftrvxmtrx
       chris-martin
     ];
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/fl/fldigi/package.nix b/pkgs/by-name/fl/fldigi/package.nix
index ce45fc6315ab..af7668fb45dc 100644
--- a/pkgs/by-name/fl/fldigi/package.nix
+++ b/pkgs/by-name/fl/fldigi/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       relrod
-      ftrvxmtrx
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/op/openal-soft/package.nix b/pkgs/by-name/op/openal-soft/package.nix
index 76430b24fede..1edaa974cb35 100644
--- a/pkgs/by-name/op/openal-soft/package.nix
+++ b/pkgs/by-name/op/openal-soft/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/kcat/openal-soft/blob/master/ChangeLog";
     license = lib.licenses.lgpl2;
     pkgConfigModules = [ "openal" ];
-    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/pc/pcalc/package.nix b/pkgs/by-name/pc/pcalc/package.nix
index b59ed2da4bd6..a895def916b0 100644
--- a/pkgs/by-name/pc/pcalc/package.nix
+++ b/pkgs/by-name/pc/pcalc/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     description = "Programmer's calculator";
     mainProgram = "pcalc";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/sc/schismtracker/package.nix b/pkgs/by-name/sc/schismtracker/package.nix
index 209edd2a2af1..6eee78869099 100644
--- a/pkgs/by-name/sc/schismtracker/package.nix
+++ b/pkgs/by-name/sc/schismtracker/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://schismtracker.org/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    maintainers = [ ];
     mainProgram = "schismtracker";
   };
 })
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 55695e729a49..dc3d1a7c62a6 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -249,7 +249,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = meta // {
     maintainers = with lib.maintainers; [
-      ftrvxmtrx
       timokau
       ma27
     ];
diff --git a/pkgs/by-name/un/uni-vga/package.nix b/pkgs/by-name/un/uni-vga/package.nix
index 03ec266767d1..c7f5a0af6fbd 100644
--- a/pkgs/by-name/un/uni-vga/package.nix
+++ b/pkgs/by-name/un/uni-vga/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Unicode VGA font";
-    maintainers = [ lib.maintainers.ftrvxmtrx ];
+    maintainers = [ ];
     homepage = "http://www.inp.nsk.su/~bolkhov/files/fonts/univga/";
     license = lib.licenses.mit;
   };
diff --git a/pkgs/by-name/ut/utf8proc/package.nix b/pkgs/by-name/ut/utf8proc/package.nix
index d9910efaaf72..b7fe0952ffdf 100644
--- a/pkgs/by-name/ut/utf8proc/package.nix
+++ b/pkgs/by-name/ut/utf8proc/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = [
-      lib.maintainers.ftrvxmtrx
       lib.maintainers.sternenseemann
     ];
   };
diff --git a/pkgs/desktops/enlightenment/econnman/default.nix b/pkgs/desktops/enlightenment/econnman/default.nix
index e479fee069e0..f25f88ac8c4d 100644
--- a/pkgs/desktops/enlightenment/econnman/default.nix
+++ b/pkgs/desktops/enlightenment/econnman/default.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       matejc
-      ftrvxmtrx
     ];
     teams = [ lib.teams.enlightenment ];
   };
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index c5682badc019..5bde39c8e2eb 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -247,7 +247,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       matejc
-      ftrvxmtrx
     ];
     teams = [ lib.teams.enlightenment ];
   };
diff --git a/pkgs/desktops/enlightenment/enlightenment/default.nix b/pkgs/desktops/enlightenment/enlightenment/default.nix
index 00946d81d8d8..5e5cf21685b1 100644
--- a/pkgs/desktops/enlightenment/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/enlightenment/default.nix
@@ -88,7 +88,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       matejc
-      ftrvxmtrx
     ];
     teams = [ lib.teams.enlightenment ];
   };
diff --git a/pkgs/desktops/enlightenment/rage/default.nix b/pkgs/desktops/enlightenment/rage/default.nix
index 3e7f8f2abfa0..e5f96b3f5383 100644
--- a/pkgs/desktops/enlightenment/rage/default.nix
+++ b/pkgs/desktops/enlightenment/rage/default.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       matejc
-      ftrvxmtrx
     ];
     teams = [ lib.teams.enlightenment ];
   };
diff --git a/pkgs/desktops/enlightenment/terminology/default.nix b/pkgs/desktops/enlightenment/terminology/default.nix
index 9d1d82654e47..fbd83cf3b165 100644
--- a/pkgs/desktops/enlightenment/terminology/default.nix
+++ b/pkgs/desktops/enlightenment/terminology/default.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       matejc
-      ftrvxmtrx
     ];
     teams = [ lib.teams.enlightenment ];
   };
diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
index ca1e4306bd4e..639f1f482aa0 100644
--- a/pkgs/development/python-modules/python-efl/default.nix
+++ b/pkgs/development/python-modules/python-efl/default.nix
@@ -87,7 +87,6 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [
       matejc
-      ftrvxmtrx
     ];
     teams = [ lib.teams.enlightenment ];
   };
diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index cea81636451e..1ec37dc69a3d 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -135,7 +135,6 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       bbarker
-      ftrvxmtrx
       kovirobi
       matthewdargan
       ylh
