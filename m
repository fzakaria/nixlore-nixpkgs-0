From: "kulczwoj" <kulczwoj.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixinsight: 1.9.5-20260917 -> 1.9.5-20260927
Date: Mon, 28 Sep 2026 13:11:27 +0000
Message-ID: <567870.patch.bf94641a32c7@nixpkgs.nixlore.dev>
In-Reply-To: <567870@nixpkgs.nixlore.dev>
References: <567870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567870/commits/bf94641a32c7ac838e0d01b748349b1d0a29cbf7
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 4 ++--
 pkgs/by-name/pi/pixinsight/package.nix | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index b2d5864e454a..19fba2960dd2 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.5-20260917";
+  version = "1.9.5-20260927";
 
   src = requireFile {
     name = "PI-linux-x64-gpu-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-Aykg4++BKHTXJcHLr6/QwrZjKF6WmMxC1zw0x8DDrbQ=";
+    hash = "sha256-xbC6971cSWkqDNnB6UTTL+Aj0nTHzZNUSWqKjQpnaow=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 038ba4831bf4..e99644972074 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -49,6 +49,7 @@ buildFHSEnv {
 
       alsa-lib
       libxkbcommon
+      wayland
 
       libGL
       libdrm
@@ -56,6 +57,7 @@ buildFHSEnv {
       qt6Packages.qtbase
       gtk3
       fontconfig
+      freetype
       libjpeg8
       gd
 
