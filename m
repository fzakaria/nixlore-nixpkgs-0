From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] principia: 2026.07.15 -> 2026.09.19
Date: Sun, 20 Sep 2026 12:41:49 +0000
Message-ID: <565227.patch.eb9f923852a3@nixpkgs.nixlore.dev>
In-Reply-To: <565227@nixpkgs.nixlore.dev>
References: <565227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565227/commits/eb9f923852a38d07e0b659609ecb6d9ff4a01511
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bithack/principia/compare/2026.07.15...2026.09.19

Changelog: https://principia-web.se/wiki/Changelog#2026-09-19
---
 pkgs/by-name/pr/principia/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/principia/package.nix b/pkgs/by-name/pr/principia/package.nix
index 4c956d9f11d4..cef9aef8be15 100644
--- a/pkgs/by-name/pr/principia/package.nix
+++ b/pkgs/by-name/pr/principia/package.nix
@@ -4,11 +4,9 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  wrapGAppsHook3,
 
   curl,
   freetype,
-  gtk3,
   libGL,
   libjpeg,
   libpng,
@@ -17,25 +15,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "principia";
-  version = "2026.07.15";
+  version = "2026.09.19";
 
   src = fetchFromGitHub {
     owner = "Bithack";
     repo = "principia";
     tag = finalAttrs.version;
-    hash = "sha256-kIUi5vXXI3R2P4ZsbfLdfmRexfpk0zWZAMhUjreZPuA=";
+    hash = "sha256-376lezpSdl1m19W5NnyPWiYDvqCG8OovBxmfGJJmC+k=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    wrapGAppsHook3
   ];
 
   buildInputs = [
     curl
     freetype
-    gtk3
     libGL
     libjpeg
     libpng
