From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove auntie
Date: Mon, 07 Dec 2026 17:38:52 +0000
Message-ID: <598841.patch.ed7cb514cf21@nixpkgs.nixlore.dev>
In-Reply-To: <598841@nixpkgs.nixlore.dev>
References: <598841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598841/commits/ed7cb514cf217c029afb4cb28d50a488228db35b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.
---
 maintainers/maintainer-list.nix                     | 6 ------
 pkgs/by-name/ar/arduino-core-unwrapped/package.nix  | 1 -
 pkgs/by-name/ip/ipafont/package.nix                 | 2 +-
 pkgs/by-name/ko/kochi-substitute-naga10/package.nix | 2 +-
 pkgs/by-name/ko/kochi-substitute/package.nix        | 2 +-
 pkgs/by-name/me/mecab/package.nix                   | 2 +-
 pkgs/by-name/nk/nkf/package.nix                     | 2 +-
 pkgs/by-name/tm/tmuxinator/package.nix              | 3 +--
 pkgs/by-name/ty/typespeed/package.nix               | 2 +-
 pkgs/servers/asterisk/default.nix                   | 1 -
 10 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3db446864cc3..a566702a88e2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2968,12 +2968,6 @@
     githubId = 52001167;
     name = "Auguste Baum";
   };
-  auntie = {
-    email = "auntieNeo@gmail.com";
-    github = "auntieNeo";
-    githubId = 574938;
-    name = "Jonathan Glines";
-  };
   AureliusGemini = {
     github = "AureliusGemini";
     githubId = 93374856;
diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
index c8d9731c4ca6..ebf969058a7c 100644
--- a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
+++ b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
@@ -298,7 +298,6 @@ stdenv.mkDerivation rec {
     ];
     maintainers = with lib.maintainers; [
       antono
-      auntie
       robberer
       bjornfor
     ];
diff --git a/pkgs/by-name/ip/ipafont/package.nix b/pkgs/by-name/ip/ipafont/package.nix
index 118d35ce4108..4ad4881a33ea 100644
--- a/pkgs/by-name/ip/ipafont/package.nix
+++ b/pkgs/by-name/ip/ipafont/package.nix
@@ -25,6 +25,6 @@ stdenvNoCC.mkDerivation {
     '';
     homepage = "https://moji.or.jp/ipafont/";
     license = lib.licenses.ipa;
-    maintainers = [ lib.maintainers.auntie ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ko/kochi-substitute-naga10/package.nix b/pkgs/by-name/ko/kochi-substitute-naga10/package.nix
index b6b12ee5087d..332e12771267 100644
--- a/pkgs/by-name/ko/kochi-substitute-naga10/package.nix
+++ b/pkgs/by-name/ko/kochi-substitute-naga10/package.nix
@@ -34,6 +34,6 @@ stdenvNoCC.mkDerivation rec {
       Debian version.
     '';
     license = lib.licenses.unfreeRedistributable;
-    maintainers = [ lib.maintainers.auntie ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ko/kochi-substitute/package.nix b/pkgs/by-name/ko/kochi-substitute/package.nix
index dcf2d22e3e6e..198e6e4f10d9 100644
--- a/pkgs/by-name/ko/kochi-substitute/package.nix
+++ b/pkgs/by-name/ko/kochi-substitute/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation {
       from the naga10 font.
     '';
     license = lib.licenses.wadalab;
-    maintainers = [ lib.maintainers.auntie ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/me/mecab/package.nix b/pkgs/by-name/me/mecab/package.nix
index 271e73be5426..dc508a3325be 100644
--- a/pkgs/by-name/me/mecab/package.nix
+++ b/pkgs/by-name/me/mecab/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (
         license = lib.licenses.bsd3;
         platforms = lib.platforms.unix;
         mainProgram = "mecab";
-        maintainers = with lib.maintainers; [ auntie ];
+        maintainers = [ ];
       };
     }
   )
diff --git a/pkgs/by-name/nk/nkf/package.nix b/pkgs/by-name/nk/nkf/package.nix
index 166d563d6e16..6020fc5aca50 100644
--- a/pkgs/by-name/nk/nkf/package.nix
+++ b/pkgs/by-name/nk/nkf/package.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://nkf.osdn.jp/";
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.auntie ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/tm/tmuxinator/package.nix b/pkgs/by-name/tm/tmuxinator/package.nix
index 21318327a896..3ed5225788bf 100644
--- a/pkgs/by-name/tm/tmuxinator/package.nix
+++ b/pkgs/by-name/tm/tmuxinator/package.nix
@@ -56,8 +56,7 @@ buildRubyGem rec {
     description = "Manage complex tmux sessions easily";
     homepage = "https://github.com/tmuxinator/tmuxinator";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      auntie
+    maintainers = [
     ];
     platforms = lib.platforms.unix;
     mainProgram = "tmuxinator";
diff --git a/pkgs/by-name/ty/typespeed/package.nix b/pkgs/by-name/ty/typespeed/package.nix
index 52c7044d60c1..86adb537c34f 100644
--- a/pkgs/by-name/ty/typespeed/package.nix
+++ b/pkgs/by-name/ty/typespeed/package.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://typespeed.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.auntie ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index 167789f1d4c0..74a8ad1de20e 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -157,7 +157,6 @@ let
         license = lib.licenses.gpl2Only;
         mainProgram = "asterisk";
         maintainers = with lib.maintainers; [
-          auntie
           DerTim1
           yorickvp
         ];
