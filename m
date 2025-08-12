From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libtas: 1.4.5 -> 1.4.6
Date: Tue, 12 Aug 2025 15:36:39 +0000
Message-ID: <433123.patch.83efe7948832@nixpkgs.nixlore.dev>
In-Reply-To: <433123@nixpkgs.nixlore.dev>
References: <433123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433123/commits/83efe794883232b43c13a25f5383022456062cc7
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps libtas to 1.4.6. The new version depends now on Lua 5.4.
---
 pkgs/by-name/li/libtas/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index f4ca0fb87aa3..de6040ba8a93 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -7,7 +7,7 @@
   SDL2,
   alsa-lib,
   ffmpeg,
-  lua5_3,
+  lua5_4,
   qt5,
   file,
   binutils,
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtas";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "clementgallet";
     repo = "libTAS";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-n4iaJG9k+/TFfGMDCYL83Z6paxpm/gY3thP9T84GeQU=";
+    hash = "sha256-/hyKJ8HGLN7hT+9If/lcp0C7GnhJMRpc7EKDgA1kQcI=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     alsa-lib
     ffmpeg
-    lua5_3
+    lua5_4
     qt5.qtbase
   ];
 
