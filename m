From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rmg: 0.8.0 -> 0.8.5
Date: Fri, 17 Oct 2025 08:34:01 +0000
Message-ID: <452863.patch.26a5d90f74b6@nixpkgs.nixlore.dev>
In-Reply-To: <452863@nixpkgs.nixlore.dev>
References: <452863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452863/commits/26a5d90f74b60d0376a97581db5489f48b5a87fe
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Rosalie241/RMG/releases/tag/v0.8.5
---
 pkgs/by-name/rm/rmg/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index fe3fd28bae09..7e3735041934 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -10,12 +10,12 @@
   hidapi,
   libpng,
   libsamplerate,
+  libusb1,
   minizip,
   nasm,
   pkg-config,
   qt6Packages,
-  SDL2,
-  SDL2_net,
+  sdl3,
   speexdsp,
   vulkan-headers,
   vulkan-loader,
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmg";
-  version = "0.8.0";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "Rosalie241";
     repo = "RMG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XMYHzPE5h9gD1fpN8b5YwOpY5zYCsYYQnof2MHDHa3E=";
+    hash = "sha256-LVOve6V/uQQCyDzkLM2pt2tz8/n2n557miYnKH3lJZQ=";
   };
 
   nativeBuildInputs = [
@@ -53,9 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     hidapi
     libpng
     libsamplerate
+    libusb1
     minizip
-    SDL2
-    SDL2_net
+    sdl3
     speexdsp
     vulkan-headers
     vulkan-loader
