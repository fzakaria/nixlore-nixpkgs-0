From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop hjones2199
Date: Wed, 10 Sep 2025 19:06:39 +0000
Message-ID: <441857.patch.b4ac268a3d62@nixpkgs.nixlore.dev>
In-Reply-To: <441857@nixpkgs.nixlore.dev>
References: <441857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441857/commits/b4ac268a3d62a9488fe01dbe4eaaf3e3d2259f68
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023.
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/applications/science/astronomy/celestia/default.nix    | 1 -
 pkgs/by-name/cf/cfitsio/package.nix                         | 1 -
 pkgs/by-name/ks/kstars/package.nix                          | 1 -
 pkgs/by-name/li/libnova/package.nix                         | 1 -
 pkgs/by-name/li/librtprocess/package.nix                    | 1 -
 pkgs/by-name/ph/phd2/package.nix                            | 1 -
 pkgs/by-name/si/siril/package.nix                           | 1 -
 pkgs/by-name/st/stellarsolver/package.nix                   | 1 -
 pkgs/by-name/wc/wcslib/package.nix                          | 1 -
 pkgs/development/libraries/boost/generic.nix                | 1 -
 .../libraries/science/astronomy/indilib/default.nix         | 1 -
 .../libraries/science/astronomy/indilib/indi-3rdparty.nix   | 1 -
 13 files changed, 18 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4c763e3d157c..4a012dffe345 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10300,12 +10300,6 @@
     github = "hitsmaxft";
     githubId = 352727;
   };
-  hjones2199 = {
-    email = "hjones2199@gmail.com";
-    github = "hjones2199";
-    githubId = 5525217;
-    name = "Hunter Jones";
-  };
   hkjn = {
     email = "me@hkjn.me";
     name = "Henrik Jonsson";
diff --git a/pkgs/applications/science/astronomy/celestia/default.nix b/pkgs/applications/science/astronomy/celestia/default.nix
index 28e3ac87a3d0..67942ed248ad 100644
--- a/pkgs/applications/science/astronomy/celestia/default.nix
+++ b/pkgs/applications/science/astronomy/celestia/default.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/CelestiaProject/Celestia/releases/tag/${version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      hjones2199
       returntoreality
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index 679d01068bfa..eee386de4009 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       returntoreality
       xbreak
-      hjones2199
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 70eb1b865a68..4a5fc04b41bd 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       timput
-      hjones2199
       returntoreality
     ];
   };
diff --git a/pkgs/by-name/li/libnova/package.nix b/pkgs/by-name/li/libnova/package.nix
index 6b9cab2464e7..4cd10c707fa9 100644
--- a/pkgs/by-name/li/libnova/package.nix
+++ b/pkgs/by-name/li/libnova/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "http://libnova.sf.net";
     license = licenses.gpl2;
     maintainers = with maintainers; [
-      hjones2199
       returntoreality
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/li/librtprocess/package.nix b/pkgs/by-name/li/librtprocess/package.nix
index 109157f0743a..e727bc22ead9 100644
--- a/pkgs/by-name/li/librtprocess/package.nix
+++ b/pkgs/by-name/li/librtprocess/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/CarVac/librtprocess";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      hjones2199
       returntoreality
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/ph/phd2/package.nix b/pkgs/by-name/ph/phd2/package.nix
index e2779819db6f..3764f27f0d48 100644
--- a/pkgs/by-name/ph/phd2/package.nix
+++ b/pkgs/by-name/ph/phd2/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/OpenPHDGuiding/phd2/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      hjones2199
       returntoreality
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index f4757be44259..afae29ab2724 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     changelog = "https://gitlab.com/free-astro/siril/-/blob/HEAD/ChangeLog";
     maintainers = with lib.maintainers; [
-      hjones2199
       returntoreality
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/st/stellarsolver/package.nix b/pkgs/by-name/st/stellarsolver/package.nix
index a473e30b18eb..e8732dc65a01 100644
--- a/pkgs/by-name/st/stellarsolver/package.nix
+++ b/pkgs/by-name/st/stellarsolver/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Astrometric plate solving library";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      hjones2199
       returntoreality
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/wc/wcslib/package.nix b/pkgs/by-name/wc/wcslib/package.nix
index cd9eb0750cd7..5907e7370a25 100644
--- a/pkgs/by-name/wc/wcslib/package.nix
+++ b/pkgs/by-name/wc/wcslib/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
       standard library for this purpose in astronomy.
     '';
     maintainers = with lib.maintainers; [
-      hjones2199
       returntoreality
     ];
     license = lib.licenses.lgpl3Plus;
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 8eef520049e2..3f108b896400 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -252,7 +252,6 @@ stdenv.mkDerivation {
     # will succeed, but packages depending on boost-context will fail with
     # a very cryptic error message.
     badPlatforms = [ lib.systems.inspect.patterns.isMips64n32 ];
-    maintainers = with maintainers; [ hjones2199 ];
     broken =
       enableNumpy && lib.versionOlder version "1.86" && lib.versionAtLeast python.pkgs.numpy.version "2";
   };
diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index f69b2931fe73..d14bc2e9cfde 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/indilib/indi/releases/tag/v${finalAttrs.version}";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [
-      hjones2199
       sheepforce
       returntoreality
     ];
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index e7f5a5d6ba48..8e7d47050ba8 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -116,7 +116,6 @@ let
             changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
             license = licenses.lgpl2Plus;
             maintainers = with maintainers; [
-              hjones2199
               sheepforce
               returntoreality
             ];
