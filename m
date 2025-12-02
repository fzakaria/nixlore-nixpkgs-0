From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] maintainers: drop jagajaga
Date: Tue, 02 Dec 2025 20:48:31 +0000
Message-ID: <467259.patch.965d33a15052@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/965d33a150526fccc43cf2cf7b50e75448e1a36f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 0 out of 58 maintainer pings in the least 180 days.
---
 maintainers/maintainer-list.nix                            | 6 ------
 pkgs/applications/editors/vim/plugins/overrides.nix        | 1 -
 pkgs/applications/networking/remote/teamviewer/default.nix | 1 -
 pkgs/by-name/ap/apulse/package.nix                         | 1 -
 pkgs/by-name/dj/djmount/package.nix                        | 1 -
 pkgs/by-name/f2/f2fs-tools/package.nix                     | 4 +---
 pkgs/by-name/ff/ffmpegthumbnailer/package.nix              | 1 -
 pkgs/by-name/li/libdigidocpp/package.nix                   | 1 -
 pkgs/by-name/mo/moc/package.nix                            | 1 -
 pkgs/by-name/qu/qutebrowser/package.nix                    | 1 -
 pkgs/by-name/sl/slurm/package.nix                          | 1 -
 pkgs/by-name/sp/spaceFM/package.nix                        | 1 -
 pkgs/by-name/st/steam-unwrapped/package.nix                | 1 -
 pkgs/by-name/vi/viber/package.nix                          | 1 -
 pkgs/by-name/xa/xalanc/package.nix                         | 1 -
 pkgs/by-name/xk/xkblayout-state/package.nix                | 1 -
 pkgs/by-name/xm/xml-security-c/package.nix                 | 1 -
 pkgs/by-name/ya/yandex-disk/package.nix                    | 1 -
 18 files changed, 1 insertion(+), 25 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f46ce30646e3..57121e55d4cd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11598,12 +11598,6 @@
     githubId = 10690970;
     name = "James Duff";
   };
-  jagajaga = {
-    email = "ars.seroka@gmail.com";
-    github = "jagajaga";
-    githubId = 2179419;
-    name = "Arseniy Seroka";
-  };
   jakecleary = {
     email = "shout@jakecleary.net";
     github = "jakecleary";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2a7748b830ae..634bfe857d4e 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4207,7 +4207,6 @@ assertNoAdditions {
       license = lib.licenses.gpl3;
       maintainers = with lib.maintainers; [
         marcweber
-        jagajaga
         mel
       ];
       platforms = lib.platforms.unix;
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index ea7e86b4295e..b9988c35e594 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -164,7 +164,6 @@ mkDerivation rec {
       "aarch64-linux"
     ];
     maintainers = with maintainers; [
-      jagajaga
       jraygauthier
       gador
       c4patino
diff --git a/pkgs/by-name/ap/apulse/package.nix b/pkgs/by-name/ap/apulse/package.nix
index ac2ab9763b6f..67a79a6ef5bd 100644
--- a/pkgs/by-name/ap/apulse/package.nix
+++ b/pkgs/by-name/ap/apulse/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/i-rinat/apulse/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.jagajaga ];
     mainProgram = "apulse";
   };
 })
diff --git a/pkgs/by-name/dj/djmount/package.nix b/pkgs/by-name/dj/djmount/package.nix
index d28e6ea0e612..7331bc38a49e 100644
--- a/pkgs/by-name/dj/djmount/package.nix
+++ b/pkgs/by-name/dj/djmount/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
     description = "UPnP AV client, mounts as a Linux filesystem the media content of compatible UPnP AV devices";
     mainProgram = "djmount";
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.jagajaga ];
     license = lib.licenses.gpl2Plus;
   };
 }
diff --git a/pkgs/by-name/f2/f2fs-tools/package.nix b/pkgs/by-name/f2/f2fs-tools/package.nix
index 2cd29afd8782..a50001e3eeb6 100644
--- a/pkgs/by-name/f2/f2fs-tools/package.nix
+++ b/pkgs/by-name/f2/f2fs-tools/package.nix
@@ -55,8 +55,6 @@ stdenv.mkDerivation rec {
     description = "Userland tools for the f2fs filesystem";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      jagajaga
-    ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
index ccd6ee4a6abb..3dea2e20478d 100644
--- a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
+++ b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     ";
     homepage = "https://github.com/dirkvdb/ffmpegthumbnailer";
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.jagajaga ];
     platforms = platforms.unix;
     mainProgram = "ffmpegthumbnailer";
   };
diff --git a/pkgs/by-name/li/libdigidocpp/package.nix b/pkgs/by-name/li/libdigidocpp/package.nix
index a7a09e96dfee..a7e58c1dbee6 100644
--- a/pkgs/by-name/li/libdigidocpp/package.nix
+++ b/pkgs/by-name/li/libdigidocpp/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = [
       maintainers.flokli
-      maintainers.jagajaga
     ];
   };
 }
diff --git a/pkgs/by-name/mo/moc/package.nix b/pkgs/by-name/mo/moc/package.nix
index bb9c35333e23..c91d65966beb 100644
--- a/pkgs/by-name/mo/moc/package.nix
+++ b/pkgs/by-name/mo/moc/package.nix
@@ -162,7 +162,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       aethelz
       pSub
-      jagajaga
     ];
     platforms = platforms.unix;
     mainProgram = "mocp";
diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index fd4cc63cc78c..ee074b4be32d 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -168,7 +168,6 @@ python3.pkgs.buildPythonApplication {
     mainProgram = "qutebrowser";
     platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
     maintainers = with lib.maintainers; [
-      jagajaga
       rnhmjoj
       ebzzry
       dotlambda
diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index 596916865a11..6e9006561bda 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -152,7 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      jagajaga
       markuskowa
     ];
   };
diff --git a/pkgs/by-name/sp/spaceFM/package.nix b/pkgs/by-name/sp/spaceFM/package.nix
index 7a00979d9b47..d9e22a949530 100644
--- a/pkgs/by-name/sp/spaceFM/package.nix
+++ b/pkgs/by-name/sp/spaceFM/package.nix
@@ -97,7 +97,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      jagajaga
       obadz
     ];
   };
diff --git a/pkgs/by-name/st/steam-unwrapped/package.nix b/pkgs/by-name/st/steam-unwrapped/package.nix
index 513ba73b6ecc..d654ba61f9b5 100644
--- a/pkgs/by-name/st/steam-unwrapped/package.nix
+++ b/pkgs/by-name/st/steam-unwrapped/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://store.steampowered.com/";
     license = lib.licenses.unfreeRedistributable;
-    maintainers = with lib.maintainers; [ jagajaga ];
     teams = with lib.teams; [ steam ];
     mainProgram = "steam";
   };
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 158bde24d1cb..fb2461304b5a 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -196,6 +196,5 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ jagajaga ];
   };
 })
diff --git a/pkgs/by-name/xa/xalanc/package.nix b/pkgs/by-name/xa/xalanc/package.nix
index 5a98de1b8b3d..67b46d91cbc2 100644
--- a/pkgs/by-name/xa/xalanc/package.nix
+++ b/pkgs/by-name/xa/xalanc/package.nix
@@ -44,6 +44,5 @@ stdenv.mkDerivation {
     mainProgram = "Xalan";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ lib.maintainers.jagajaga ];
   };
 }
diff --git a/pkgs/by-name/xk/xkblayout-state/package.nix b/pkgs/by-name/xk/xkblayout-state/package.nix
index 85798f902184..fb9b5fd2a619 100644
--- a/pkgs/by-name/xk/xkblayout-state/package.nix
+++ b/pkgs/by-name/xk/xkblayout-state/package.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation rec {
     description = "Small command-line program to get/set the current XKB keyboard layout";
     homepage = "https://github.com/nonpop/xkblayout-state";
     license = licenses.gpl2;
-    maintainers = [ maintainers.jagajaga ];
     platforms = platforms.linux;
     mainProgram = "xkblayout-state";
   };
diff --git a/pkgs/by-name/xm/xml-security-c/package.nix b/pkgs/by-name/xm/xml-security-c/package.nix
index 6a446e80abb8..df2c5382637e 100644
--- a/pkgs/by-name/xm/xml-security-c/package.nix
+++ b/pkgs/by-name/xm/xml-security-c/package.nix
@@ -41,6 +41,5 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C++ Implementation of W3C security standards for XML";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.jagajaga ];
   };
 })
diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
index c62d25c63aa0..e79b072d1ce5 100644
--- a/pkgs/by-name/ya/yandex-disk/package.nix
+++ b/pkgs/by-name/ya/yandex-disk/package.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
     description = "Free cloud file storage service";
     maintainers = with lib.maintainers; [
       smironov
-      jagajaga
     ];
     platforms = [
       "i686-linux"
