From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove twey
Date: Sat, 28 Nov 2026 18:43:21 +0000
Message-ID: <594668.patch.d02bcb2965c8@nixpkgs.nixlore.dev>
In-Reply-To: <594668@nixpkgs.nixlore.dev>
References: <594668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594668/commits/d02bcb2965c8354d96d8d4f8d1b1b0fd49ba0738
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

twey has left the NixOS org on GitHub and, as such, can't be requested
to review updates to the packages he maintains.
---
 maintainers/maintainer-list.nix                           | 6 ------
 nixos/tests/matomo.nix                                    | 1 -
 pkgs/by-name/ap/appfire-cli/package.nix                   | 2 +-
 pkgs/by-name/en/entt/package.nix                          | 2 +-
 pkgs/by-name/gi/git-lfs/package.nix                       | 5 +----
 pkgs/by-name/gl/glfw3/package.nix                         | 5 +----
 pkgs/by-name/in/input-leap/package.nix                    | 1 -
 pkgs/by-name/li/libbacktrace/package.nix                  | 2 +-
 pkgs/by-name/ma/matomo/package.nix                        | 1 -
 pkgs/by-name/pi/picom/package.nix                         | 1 -
 pkgs/by-name/st/stdman/package.nix                        | 2 +-
 pkgs/by-name/sw/swiften/package.nix                       | 2 +-
 pkgs/development/python-modules/autologging/default.nix   | 2 +-
 pkgs/development/python-modules/automx2/default.nix       | 5 +----
 pkgs/development/python-modules/bitmath/default.nix       | 2 +-
 pkgs/development/python-modules/boltons/default.nix       | 2 +-
 pkgs/development/python-modules/click-repl/default.nix    | 2 +-
 pkgs/development/python-modules/face/default.nix          | 2 +-
 pkgs/development/python-modules/glom/default.nix          | 2 +-
 pkgs/development/python-modules/imgsize/default.nix       | 2 +-
 pkgs/development/python-modules/plover/4.nix              | 1 -
 pkgs/development/python-modules/plover/5.nix              | 1 -
 pkgs/development/python-modules/plyplus/default.nix       | 2 +-
 pkgs/development/python-modules/progressbar33/default.nix | 2 +-
 pkgs/development/python-modules/toml/default.nix          | 2 +-
 pkgs/development/tools/godot/3/default.nix                | 5 +----
 26 files changed, 19 insertions(+), 43 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3fc43fd0423..2d32eb34e3b8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30794,12 +30794,6 @@
     github = "twesterhout";
     githubId = 14264576;
   };
-  twey = {
-    email = "twey@twey.co.uk";
-    github = "Twey";
-    githubId = 101639;
-    name = "James ‘Twey’ Kay";
-  };
   twhitehead = {
     name = "Tyson Whitehead";
     email = "twhitehead@gmail.com";
diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
index 8163502e9ef2..ea7772f470fe 100644
--- a/nixos/tests/matomo.nix
+++ b/nixos/tests/matomo.nix
@@ -49,7 +49,6 @@
   meta.maintainers = with lib.maintainers; [
     florianjacob
     mmilata
-    twey
     boozedog
     leona
     osnyx
diff --git a/pkgs/by-name/ap/appfire-cli/package.nix b/pkgs/by-name/ap/appfire-cli/package.nix
index 013624d025b0..5308c08c61e6 100644
--- a/pkgs/by-name/ap/appfire-cli/package.nix
+++ b/pkgs/by-name/ap/appfire-cli/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://support.appfire.com/space/ACLI/60555464/Appfire+Command+Line+Interface+(CLI)";
     license = lib.licenses.unfreeRedistributable;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
     mainProgram = "acli";
     inherit (jre.meta) platforms;
   };
diff --git a/pkgs/by-name/en/entt/package.nix b/pkgs/by-name/en/entt/package.nix
index 85738a164782..ca34b535c33a 100644
--- a/pkgs/by-name/en/entt/package.nix
+++ b/pkgs/by-name/en/entt/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/skypjack/entt";
     description = "Header-only, tiny and easy to use library for game programming and much more written in modern C++";
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     license = lib.licenses.mit;
   };
diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
index a74c1d025689..bfa7dc11d1e5 100644
--- a/pkgs/by-name/gi/git-lfs/package.nix
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -110,10 +110,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://git-lfs.github.com/";
     changelog = "https://github.com/git-lfs/git-lfs/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      twey
-      savtrip
-    ];
+    maintainers = with lib.maintainers; [ savtrip ];
     mainProgram = "git-lfs";
   };
 })
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 711406030b70..c403e1a0c58d 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -107,10 +107,7 @@ stdenv.mkDerivation {
     description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
     homepage = "https://www.glfw.org/";
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [
-      Scrumplex
-      twey
-    ];
+    maintainers = with lib.maintainers; [ Scrumplex ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 }
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index b34f38cce804..8767f1008ada 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       phryneas
-      twey
       shymega
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
index 2b1fffe8e1a0..376c00e88f08 100644
--- a/pkgs/by-name/li/libbacktrace/package.nix
+++ b/pkgs/by-name/li/libbacktrace/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation {
   meta = {
     description = "C library that may be linked into a C/C++ program to produce symbolic backtraces";
     homepage = "https://github.com/ianlancetaylor/libbacktrace";
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
     license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 776e7fb05843..7d4f60f93065 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -118,7 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       florianjacob
       sebbel
-      twey
       boozedog
       niklaskorz
       leona
diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 6eb2ec459018..35241c5c283f 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -133,7 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       gepbird
       thiagokokada
-      twey
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/st/stdman/package.nix b/pkgs/by-name/st/stdman/package.nix
index 0fed31e5a660..77237f28b212 100644
--- a/pkgs/by-name/st/stdman/package.nix
+++ b/pkgs/by-name/st/stdman/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/jeaye/stdman";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.twey ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sw/swiften/package.nix b/pkgs/by-name/sw/swiften/package.nix
index 6c34a095b95f..164fe834b2fb 100644
--- a/pkgs/by-name/sw/swiften/package.nix
+++ b/pkgs/by-name/sw/swiften/package.nix
@@ -94,6 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://swift.im/swiften.html";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.twey ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/autologging/default.nix b/pkgs/development/python-modules/autologging/default.nix
index 435eb2cabe41..cd67031efa4d 100644
--- a/pkgs/development/python-modules/autologging/default.nix
+++ b/pkgs/development/python-modules/autologging/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/mzipay/Autologging";
     changelog = "https://github.com/mzipay/Autologging/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
index 129ce77606c1..7ecce4b6bf9d 100644
--- a/pkgs/development/python-modules/automx2/default.nix
+++ b/pkgs/development/python-modules/automx2/default.nix
@@ -40,9 +40,6 @@ buildPythonPackage rec {
     homepage = "https://rseichter.github.io/automx2/";
     changelog = "https://github.com/rseichter/automx2/blob/${version}/CHANGELOG";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      twey
-      aras14hd
-    ];
+    maintainers = with lib.maintainers; [ aras14hd ];
   };
 }
diff --git a/pkgs/development/python-modules/bitmath/default.nix b/pkgs/development/python-modules/bitmath/default.nix
index 87c00c52e548..92efe55b74e0 100644
--- a/pkgs/development/python-modules/bitmath/default.nix
+++ b/pkgs/development/python-modules/bitmath/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/timlnx/bitmath";
     changelog = "https://github.com/timlnx/bitmath/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
     mainProgram = "bitmath";
   };
 })
diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
index c186017c9c13..e9783b0e4042 100644
--- a/pkgs/development/python-modules/boltons/default.nix
+++ b/pkgs/development/python-modules/boltons/default.nix
@@ -56,6 +56,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mahmoud/boltons";
     changelog = "https://github.com/mahmoud/boltons/blob/${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/click-repl/default.nix b/pkgs/development/python-modules/click-repl/default.nix
index 5dffa0168649..0451bcd8135d 100644
--- a/pkgs/development/python-modules/click-repl/default.nix
+++ b/pkgs/development/python-modules/click-repl/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/click-contrib/click-repl";
     description = "Subcommand REPL for click apps";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/face/default.nix b/pkgs/development/python-modules/face/default.nix
index b6594a83bafa..822390b172be 100644
--- a/pkgs/development/python-modules/face/default.nix
+++ b/pkgs/development/python-modules/face/default.nix
@@ -39,6 +39,6 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/mahmoud/face";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/glom/default.nix b/pkgs/development/python-modules/glom/default.nix
index 3f0012ed0a52..24f5e4b29d8a 100644
--- a/pkgs/development/python-modules/glom/default.nix
+++ b/pkgs/development/python-modules/glom/default.nix
@@ -67,7 +67,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/mahmoud/glom";
     changelog = "https://github.com/mahmoud/glom/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
     mainProgram = "glom";
   };
 }
diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
index d3ccf212057c..81fd952bba41 100644
--- a/pkgs/development/python-modules/imgsize/default.nix
+++ b/pkgs/development/python-modules/imgsize/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     description = "Pure Python image size library";
     homepage = "https://github.com/ojii/imgsize";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/plover/4.nix b/pkgs/development/python-modules/plover/4.nix
index 1dbfdff6147f..9e23602ce2d6 100644
--- a/pkgs/development/python-modules/plover/4.nix
+++ b/pkgs/development/python-modules/plover/4.nix
@@ -99,7 +99,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://www.openstenoproject.org/plover/";
     mainProgram = "plover";
     maintainers = with lib.maintainers; [
-      twey
       kovirobi
       pandapip1
       ShamrockLee
diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index 5d41a8145eb0..695b239a43cd 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -164,7 +164,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://www.openstenoproject.org/plover/";
     mainProgram = "plover";
     maintainers = with lib.maintainers; [
-      twey
       kovirobi
       pandapip1
       ShamrockLee
diff --git a/pkgs/development/python-modules/plyplus/default.nix b/pkgs/development/python-modules/plyplus/default.nix
index 6981af01ea74..e9ee4fe3e0bd 100644
--- a/pkgs/development/python-modules/plyplus/default.nix
+++ b/pkgs/development/python-modules/plyplus/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/erezsh/plyplus";
     description = "General-purpose parser built on top of PLY";
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/development/python-modules/progressbar33/default.nix b/pkgs/development/python-modules/progressbar33/default.nix
index faf05a0a7a84..50a5972db079 100644
--- a/pkgs/development/python-modules/progressbar33/default.nix
+++ b/pkgs/development/python-modules/progressbar33/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/progressbar33/";
     description = "Text progressbar library for python";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/toml/default.nix b/pkgs/development/python-modules/toml/default.nix
index 01582ed87251..c5b197e0318c 100644
--- a/pkgs/development/python-modules/toml/default.nix
+++ b/pkgs/development/python-modules/toml/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     description = "Python library for parsing and creating TOML";
     homepage = "https://github.com/uiri/toml";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index c7a4499234f6..05c9dff1a94a 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -219,9 +219,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     mainProgram = "godot3";
-    maintainers = with lib.maintainers; [
-      rotaerk
-      twey
-    ];
+    maintainers = with lib.maintainers; [ rotaerk ];
   };
 })
