From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixinsight: 1.9.3-20250402 -> 1.9.4-20260512
Date: Wed, 20 May 2026 08:38:55 +0000
Message-ID: <522180.patch.12f1cb864499@nixpkgs.nixlore.dev>
In-Reply-To: <522180@nixpkgs.nixlore.dev>
References: <522180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522180/commits/12f1cb864499db4bf704953f2f5a7b4bd89b3502
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 4 ++--
 pkgs/by-name/pi/pixinsight/package.nix | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index 06cb980f0fdc..75d49ddfc54f 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.3-20250402";
+  version = "1.9.4-20260512";
 
   src = requireFile {
     name = "PI-linux-x64-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-MOAWH64A13vVLeNiBC9nO78P0ELmXXHR5ilh5uUhWhs=";
+    hash = "sha256-VRJjPsVpJIYzvCmnXaNA4Kx868T22AoPqZ+lJEGAQn4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index a228e528d164..0cbed4a99ba5 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -62,6 +62,7 @@ buildFHSEnv {
 
       libGL
       libdrm
+      vulkan-loader
       qt6Packages.qtbase
       gtk3
       fontconfig
@@ -71,6 +72,7 @@ buildFHSEnv {
       libssh2
       libpsl
       libidn2
+      libnghttp2
 
       brotli
       libdeflate
