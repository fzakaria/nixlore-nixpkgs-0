From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] maintainers: remove Madouura
Date: Sun, 14 Sep 2025 09:27:02 +0000
Message-ID: <442867.patch.1c5a1d77f875@nixpkgs.nixlore.dev>
In-Reply-To: <442867@nixpkgs.nixlore.dev>
References: <442867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442867/commits/1c5a1d77f87594f3e8fa6bcdad2983b69864ac7b
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer has not been active in nixpkgs for over a year, and not been
responding to maintainer pings for even longer.
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/applications/misc/lutris/default.nix                   | 1 -
 pkgs/by-name/ar/ares/package.nix                            | 3 ---
 pkgs/by-name/bc/bcachefs-tools/package.nix                  | 1 -
 pkgs/by-name/bl/blaze/package.nix                           | 1 -
 pkgs/by-name/do/dolphin-emu-primehack/package.nix           | 1 -
 pkgs/by-name/ea/easyjson/package.nix                        | 1 -
 pkgs/by-name/fr/frugally-deep/package.nix                   | 1 -
 pkgs/by-name/ge/geticons/package.nix                        | 1 -
 pkgs/by-name/ko/kokkos/package.nix                          | 1 -
 pkgs/by-name/qu/quicktemplate/package.nix                   | 1 -
 pkgs/by-name/ra/rapidjson/package.nix                       | 1 -
 pkgs/by-name/sn/sndio/package.nix                           | 1 -
 pkgs/by-name/st/statik/package.nix                          | 1 -
 pkgs/by-name/sv/svt-av1/package.nix                         | 1 -
 pkgs/by-name/te/tetrd/package.nix                           | 1 -
 pkgs/by-name/te/tewisay/package.nix                         | 1 -
 pkgs/by-name/ti/tinygo/package.nix                          | 1 -
 pkgs/by-name/to/tokyonight-gtk-theme/package.nix            | 1 -
 pkgs/by-name/tr/triton-llvm/package.nix                     | 1 -
 pkgs/by-name/vl/vlang/package.nix                           | 1 -
 pkgs/development/python-modules/barectf/default.nix         | 1 -
 .../python-modules/desktop-entry-lib/default.nix            | 1 -
 pkgs/development/python-modules/merkletools/default.nix     | 1 -
 pkgs/development/python-modules/protonup-ng/default.nix     | 1 -
 .../python-modules/sphinx-markdown-tables/default.nix       | 1 -
 pkgs/development/python-modules/triton/default.nix          | 1 -
 27 files changed, 34 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dc243490f1a1..3401af7e0bd1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15431,12 +15431,6 @@
     name = "madonius";
     matrix = "@madonius:entropia.de";
   };
-  Madouura = {
-    email = "madouura@gmail.com";
-    github = "Madouura";
-    githubId = 93990818;
-    name = "Madoura";
-  };
   maeve = {
     email = "mrey@mailbox.org";
     matrix = "@maeve:catgirl.cloud";
diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 1b30138301e0..481f524194b4 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -156,7 +156,6 @@ buildPythonApplication rec {
     description = "Open Source gaming platform for GNU/Linux";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      Madouura
       rapiteanu
     ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
index 49889b2ee150..39d4bb316fba 100644
--- a/pkgs/by-name/ar/ares/package.nix
+++ b/pkgs/by-name/ar/ares/package.nix
@@ -121,9 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open-source multi-system emulator with a focus on accuracy and preservation";
     license = lib.licenses.isc;
     mainProgram = "ares";
-    maintainers = with lib.maintainers; [
-      Madouura
-    ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 537a4c520508..1aa5118417dc 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -134,7 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       davidak
       johnrtitor
-      Madouura
     ];
     platforms = lib.platforms.linux;
     mainProgram = "bcachefs";
diff --git a/pkgs/by-name/bl/blaze/package.nix b/pkgs/by-name/bl/blaze/package.nix
index 4b0568307701..793a318d45c0 100644
--- a/pkgs/by-name/bl/blaze/package.nix
+++ b/pkgs/by-name/bl/blaze/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High performance C++ math library";
     homepage = "https://bitbucket.org/blaze-lib/blaze";
     license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ Madouura ];
     platforms = platforms.unix;
   };
 })
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 7a7651ca334d..25f704b90df3 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -168,7 +168,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/shiiion/dolphin";
     description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ Madouura ];
     broken = stdenv.hostPlatform.isDarwin;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/ea/easyjson/package.nix b/pkgs/by-name/ea/easyjson/package.nix
index 97d6ddd6f845..17686896ed13 100644
--- a/pkgs/by-name/ea/easyjson/package.nix
+++ b/pkgs/by-name/ea/easyjson/package.nix
@@ -23,6 +23,5 @@ buildGoModule rec {
     description = "Fast JSON serializer for Go";
     mainProgram = "easyjson";
     license = licenses.mit;
-    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
index 7435378c68f4..a07509644fb7 100644
--- a/pkgs/by-name/fr/frugally-deep/package.nix
+++ b/pkgs/by-name/fr/frugally-deep/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Header-only library for using Keras (TensorFlow) models in C++";
     homepage = "https://github.com/Dobiasd/frugally-deep";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ Madouura ];
     platforms = platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ge/geticons/package.nix b/pkgs/by-name/ge/geticons/package.nix
index 8abc67d636a7..323f8c3c5660 100644
--- a/pkgs/by-name/ge/geticons/package.nix
+++ b/pkgs/by-name/ge/geticons/package.nix
@@ -24,6 +24,5 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "geticons";
     homepage = "https://git.sr.ht/~zethra/geticons";
     license = with licenses; [ gpl3Plus ];
-    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/by-name/ko/kokkos/package.nix b/pkgs/by-name/ko/kokkos/package.nix
index 4c3f199d7677..51ec26644676 100644
--- a/pkgs/by-name/ko/kokkos/package.nix
+++ b/pkgs/by-name/ko/kokkos/package.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
       asl20
       llvm-exception
     ];
-    maintainers = with maintainers; [ Madouura ];
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
diff --git a/pkgs/by-name/qu/quicktemplate/package.nix b/pkgs/by-name/qu/quicktemplate/package.nix
index 6f6afe08d811..68409b3e7314 100644
--- a/pkgs/by-name/qu/quicktemplate/package.nix
+++ b/pkgs/by-name/qu/quicktemplate/package.nix
@@ -20,7 +20,6 @@ buildGoModule rec {
     homepage = "https://github.com/valyala/quicktemplate";
     description = "Fast, powerful, yet easy to use template engine for Go";
     license = licenses.mit;
-    maintainers = with maintainers; [ Madouura ];
     mainProgram = "qtc";
   };
 }
diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index 44f01c91763e..0307b3458b95 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = [
       lib.maintainers.dotlambda
-      lib.maintainers.Madouura
       lib.maintainers.tobim
     ];
   };
diff --git a/pkgs/by-name/sn/sndio/package.nix b/pkgs/by-name/sn/sndio/package.nix
index aa5ba4e85abd..96be144f53d0 100644
--- a/pkgs/by-name/sn/sndio/package.nix
+++ b/pkgs/by-name/sn/sndio/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.sndio.org";
     description = "Small audio and MIDI framework part of the OpenBSD project";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ Madouura ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/st/statik/package.nix b/pkgs/by-name/st/statik/package.nix
index 8c965a73220d..ac3db0c0f565 100644
--- a/pkgs/by-name/st/statik/package.nix
+++ b/pkgs/by-name/st/statik/package.nix
@@ -32,6 +32,5 @@ buildGoModule rec {
     description = "Embed files into a Go executable";
     mainProgram = "statik";
     license = licenses.asl20;
-    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 71d65c1d9311..53eed9de216e 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
       aom
       bsd3
     ];
-    maintainers = with maintainers; [ Madouura ];
     mainProgram = "SvtAv1EncApp";
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix
index d979ba73d92b..d716e7f3fa71 100644
--- a/pkgs/by-name/te/tetrd/package.nix
+++ b/pkgs/by-name/te/tetrd/package.nix
@@ -82,6 +82,5 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/by-name/te/tewisay/package.nix b/pkgs/by-name/te/tewisay/package.nix
index 0a5a57534db7..50a5fa78a04a 100644
--- a/pkgs/by-name/te/tewisay/package.nix
+++ b/pkgs/by-name/te/tewisay/package.nix
@@ -36,7 +36,6 @@ buildGoModule {
     homepage = "https://github.com/raymond-w-ko/tewisay";
     description = "Cowsay replacement with unicode and partial ansi escape support";
     license = with licenses; [ cc0 ];
-    maintainers = with maintainers; [ Madouura ];
     mainProgram = "tewisay";
   };
 }
diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index 7dd741b3a795..7c09a99dba2b 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -144,7 +144,6 @@ buildGoModule rec {
     description = "Go compiler for small places";
     license = licenses.bsd3;
     maintainers = with maintainers; [
-      Madouura
       muscaln
     ];
   };
diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
index fda9841253de..c7bd9417ccb7 100644
--- a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
+++ b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
@@ -120,7 +120,6 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
       license = lib.licenses.gpl3Plus;
       maintainers = with lib.maintainers; [
         garaiza-93
-        Madouura
         d3vil0p3r
       ];
       platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 2d0b979f8494..84593c31a908 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -218,7 +218,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ ncsa ];
     maintainers = with lib.maintainers; [
       SomeoneSerge
-      Madouura
     ];
     platforms = with lib.platforms; aarch64 ++ x86;
   };
diff --git a/pkgs/by-name/vl/vlang/package.nix b/pkgs/by-name/vl/vlang/package.nix
index dcf860d20446..f61d8d4fd8bd 100644
--- a/pkgs/by-name/vl/vlang/package.nix
+++ b/pkgs/by-name/vl/vlang/package.nix
@@ -120,7 +120,6 @@ stdenv.mkDerivation {
     description = "Simple, fast, safe, compiled language for developing maintainable software";
     license = licenses.mit;
     maintainers = with maintainers; [
-      Madouura
       delta231
     ];
     mainProgram = "v";
diff --git a/pkgs/development/python-modules/barectf/default.nix b/pkgs/development/python-modules/barectf/default.nix
index 968570904067..f3d7187a5e3e 100644
--- a/pkgs/development/python-modules/barectf/default.nix
+++ b/pkgs/development/python-modules/barectf/default.nix
@@ -50,6 +50,5 @@ buildPythonPackage rec {
     mainProgram = "barectf";
     homepage = "https://github.com/efficios/barectf";
     license = licenses.mit;
-    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/development/python-modules/desktop-entry-lib/default.nix b/pkgs/development/python-modules/desktop-entry-lib/default.nix
index 1c84612d8f60..69fca060ab38 100644
--- a/pkgs/development/python-modules/desktop-entry-lib/default.nix
+++ b/pkgs/development/python-modules/desktop-entry-lib/default.nix
@@ -31,6 +31,5 @@ buildPythonPackage rec {
     homepage = "https://codeberg.org/JakobDev/desktop-entry-lib";
     changelog = "https://codeberg.org/JakobDev/desktop-entry-lib/releases/tag/${version}";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/development/python-modules/merkletools/default.nix b/pkgs/development/python-modules/merkletools/default.nix
index 71e8a51b4e03..5dc519c801c1 100644
--- a/pkgs/development/python-modules/merkletools/default.nix
+++ b/pkgs/development/python-modules/merkletools/default.nix
@@ -35,6 +35,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/Tierion/pymerkletools";
     changelog = "https://github.com/Tierion/pymerkletools/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/development/python-modules/protonup-ng/default.nix b/pkgs/development/python-modules/protonup-ng/default.nix
index 8e69e1c743d3..b082dd68299c 100644
--- a/pkgs/development/python-modules/protonup-ng/default.nix
+++ b/pkgs/development/python-modules/protonup-ng/default.nix
@@ -36,7 +36,6 @@ buildPythonPackage rec {
     description = "CLI program and API to automate the installation and update of GloriousEggroll's Proton-GE";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [
-      Madouura
       cafkafk
     ];
     mainProgram = "protonup";
diff --git a/pkgs/development/python-modules/sphinx-markdown-tables/default.nix b/pkgs/development/python-modules/sphinx-markdown-tables/default.nix
index 6c9d36c69f0c..373bbd63e184 100644
--- a/pkgs/development/python-modules/sphinx-markdown-tables/default.nix
+++ b/pkgs/development/python-modules/sphinx-markdown-tables/default.nix
@@ -26,7 +26,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Sphinx extension for rendering tables written in markdown";
     homepage = "https://github.com/ryanfox/sphinx-markdown-tables";
-    maintainers = with maintainers; [ Madouura ];
     license = licenses.gpl3;
   };
 }
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index c22016654700..10094f9accee 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -317,7 +317,6 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       SomeoneSerge
-      Madouura
       derdennisop
     ];
   };
