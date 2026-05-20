From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] various: remove chewblacka as package maintainer
Date: Wed, 20 May 2026 11:17:24 +0000
Message-ID: <522210.patch.ea6f36a5fed6@nixpkgs.nixlore.dev>
In-Reply-To: <522210@nixpkgs.nixlore.dev>
References: <522210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522210/commits/ea6f36a5fed600ea50747ea53a9b2293fcc03ec8
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx-gui/package.nix        | 2 +-
 pkgs/by-name/ap/apx/package.nix            | 5 +----
 pkgs/by-name/aw/await/package.nix          | 2 +-
 pkgs/by-name/de/decent-sampler/package.nix | 1 -
 pkgs/by-name/do/docfd/package.nix          | 2 +-
 pkgs/by-name/ge/get_iplayer/package.nix    | 5 +----
 pkgs/by-name/re/remnote/package.nix        | 2 +-
 pkgs/by-name/yt/ytdownloader/package.nix   | 2 +-
 8 files changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
index 7b8a6a54148b..9b23dac23fbf 100644
--- a/pkgs/by-name/ap/apx-gui/package.nix
+++ b/pkgs/by-name/ap/apx-gui/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Vanilla-OS/apx-gui";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ chewblacka ];
+    maintainers = [ ];
     mainProgram = "apx-gui";
   };
 })
diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index b98643ae0100..8ba1af349975 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -115,10 +115,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/Vanilla-OS/apx";
     changelog = "https://github.com/Vanilla-OS/apx/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      chewblacka
-      masrlinu
-    ];
+    maintainers = with lib.maintainers; [ masrlinu ];
     mainProgram = "apx";
   };
 })
diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
index 52d943a19726..ff467f90fb03 100644
--- a/pkgs/by-name/aw/await/package.nix
+++ b/pkgs/by-name/aw/await/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small binary that runs a list of commands in parallel and awaits termination";
     homepage = "https://github.com/slavaGanzin/await";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ chewblacka ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "await";
   };
diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 123780cb2650..7ebace9899e1 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -99,7 +99,6 @@ buildFHSEnv {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       adam248
-      chewblacka
       kaptcha0
     ];
   };
diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
index d039b22058e7..71af558b3691 100644
--- a/pkgs/by-name/do/docfd/package.nix
+++ b/pkgs/by-name/do/docfd/package.nix
@@ -88,7 +88,7 @@ ocamlPackages.buildDunePackage rec {
     '';
     homepage = "https://github.com/darrenldl/docfd";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ chewblacka ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "docfd";
   };
diff --git a/pkgs/by-name/ge/get_iplayer/package.nix b/pkgs/by-name/ge/get_iplayer/package.nix
index 23ca763f815e..22e5d8262c7f 100644
--- a/pkgs/by-name/ge/get_iplayer/package.nix
+++ b/pkgs/by-name/ge/get_iplayer/package.nix
@@ -65,10 +65,7 @@ perlPackages.buildPerlPackage rec {
     license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/get-iplayer/get_iplayer";
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      rika
-      chewblacka
-    ];
+    maintainers = with lib.maintainers; [ rika ];
   };
 
 }
diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index b7adaba06ebb..3a4a14c94c40 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -39,7 +39,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "Note-taking application focused on learning and productivity";
     homepage = "https://remnote.com/";
-    maintainers = with lib.maintainers; [ chewblacka ];
+    maintainers = [ ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     mainProgram = "remnote";
diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index e84b12db4615..12458bf88c85 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -77,7 +77,7 @@ buildNpmPackage rec {
     description = "Modern GUI video and audio downloader";
     homepage = "https://github.com/aandrew-me/ytDownloader";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ chewblacka ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "ytdownloader";
   };
