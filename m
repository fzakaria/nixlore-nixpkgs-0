From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quake-injector: 07 -> 08
Date: Tue, 07 Oct 2025 16:47:09 +0000
Message-ID: <449566.patch.df97181588aa@nixpkgs.nixlore.dev>
In-Reply-To: <449566@nixpkgs.nixlore.dev>
References: <449566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449566/commits/df97181588aa781c0eacc4b8dd6719083637f1c3
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quake-injector/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quake-injector/package.nix b/pkgs/by-name/qu/quake-injector/package.nix
index da5f23d57827..31ab2a8d6042 100644
--- a/pkgs/by-name/qu/quake-injector/package.nix
+++ b/pkgs/by-name/qu/quake-injector/package.nix
@@ -17,11 +17,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "quake-injector";
-  version = "07";
+  version = "08";
 
   src = fetchzip {
     url = "https://github.com/hrehfeld/QuakeInjector/releases/download/alpha${finalAttrs.version}/QuakeInjector-alpha${finalAttrs.version}.zip";
-    hash = "sha256-Lixac9K3+9j7QvprZGzhnYuvlJV9V+ja4EipygELkWA=";
+    hash = "sha256-u2Ir7KxptgX9hcCf0GECl/z2+qSfHUdMgCoN8qbQMUs=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +38,22 @@ stdenv.mkDerivation (finalAttrs: {
         "jackson-annotations-2.13.3.jar"
         "jackson-core-2.13.3.jar"
         "jackson-databind-2.13.3.jar"
+        "commons-compress-1.27.1.jar"
+        "darklaf-core-2.7.3.jar"
+        "commons-codec-1.17.1.jar"
+        "commons-io-2.16.1.jar"
+        "commons-lang3-3.16.0.jar"
+        "darklaf-windows-2.7.3.jar"
+        "darklaf-macos-2.7.3.jar"
+        "darklaf-theme-2.7.3.jar"
+        "darklaf-property-loader-2.7.3.jar"
+        "darklaf-native-utils-2.7.3.jar"
+        "darklaf-utils-2.7.3.jar"
+        "darklaf-platform-base-2.7.3.jar"
+        "swing-extensions-laf-support-0.1.3.jar"
+        "svgSalamander-1.1.2.4.jar"
+        "swing-extensions-visual-padding-0.1.3.jar"
+        "annotations-16.0.2.jar"
       ];
 
       mkClasspath = prefix: lib.concatMapStringsSep ":" (filename: "${prefix}/${filename}") filenames;
