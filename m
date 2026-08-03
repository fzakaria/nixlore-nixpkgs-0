From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdk-sdk: 0.35.1 -> 0.37.0
Date: Mon, 03 Aug 2026 11:14:26 +0000
Message-ID: <548773.patch.c9b165350f0c@nixpkgs.nixlore.dev>
In-Reply-To: <548773@nixpkgs.nixlore.dev>
References: <548773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548773/commits/c9b165350f0cf836e9d89a749850b69a7b0cbe73
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk-sdk/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdk-sdk/package.nix b/pkgs/by-name/md/mdk-sdk/package.nix
index 0393fc617c5b..419f4bd4d8dc 100644
--- a/pkgs/by-name/md/mdk-sdk/package.nix
+++ b/pkgs/by-name/md/mdk-sdk/package.nix
@@ -12,6 +12,7 @@
   libglvnd,
   libpulseaudio,
   libxcb,
+  lz4,
   wayland,
   xz,
   zlib,
@@ -31,16 +32,16 @@ let
     }
     .${stdenv.hostPlatform.system} or "";
 
-  version = "0.35.1";
+  version = "0.37.0";
 
   linux = {
     url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${version}/mdk-sdk-linux.tar.xz";
-    hash = "sha256-qdsYWu0bRRhPTbOEeGBFhPdk3S2JpqroOz+gd3KMDts=";
+    hash = "sha256-bBneSsNHfMH2MoDddT1cOtnyWjRNYHo0UTqnjrLpk4Q=";
   };
 
   darwin = {
     url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${version}/mdk-sdk-apple.tar.xz";
-    hash = "sha256-u70LG4SiQnP9Fh0MEo7DHX1ISAvq37A9D0FMIOU/aAY=";
+    hash = "sha256-KGKzwy/unzkCUoh/dGjk0BVEUgDdMx5jy1Qt5C357DQ=";
   };
 
   sources = {
@@ -72,6 +73,7 @@ stdenv.mkDerivation {
     libglvnd
     libpulseaudio
     libxcb
+    lz4
     wayland
     xz
     zlib
