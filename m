From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulse-visualizer: 1.2.2 -> 1.3.9
Date: Tue, 12 May 2026 22:54:48 +0000
Message-ID: <519573.patch.e6d314a3b332@nixpkgs.nixlore.dev>
In-Reply-To: <519573@nixpkgs.nixlore.dev>
References: <519573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519573/commits/e6d314a3b33211ac3f39aef34da5cf954e2e8412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Audio-Solutions/pulse-visualizer/compare/v1.2.2...v1.3.9
---
 pkgs/by-name/pu/pulse-visualizer/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
index d6daa5daff67..837ffe06f4df 100644
--- a/pkgs/by-name/pu/pulse-visualizer/package.nix
+++ b/pkgs/by-name/pu/pulse-visualizer/package.nix
@@ -6,12 +6,14 @@
   ninja,
   pkg-config,
   sdl3,
+  sdl3-image,
   libpulseaudio,
   pipewire,
   fftwFloat,
   freetype,
   glew,
   libGL,
+  curl,
   yaml-cpp,
   libebur128,
   clang,
@@ -19,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pulse-visualizer";
-  version = "1.2.2";
+  version = "1.3.9";
 
   src = fetchFromGitHub {
     owner = "Audio-Solutions";
     repo = "pulse-visualizer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OnZDNNDmN+OgsfzyPOtlpy8alt62WA6BNhNPJTtrHsU=";
+    hash = "sha256-IzJXFbsbpRszJEpU98exK4EKGU8kHH51BZzokJwzPzU=";
   };
 
   nativeBuildInputs = [
@@ -37,12 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     sdl3
+    sdl3-image
     libpulseaudio
     pipewire
     fftwFloat
     freetype
     glew
     libGL
+    curl
     yaml-cpp
     libebur128
   ];
