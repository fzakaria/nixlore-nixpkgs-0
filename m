From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nanosaur2: 2.1.0-unstable-2023-05-21 -> 2.1.0-unstable-2025-12-07
Date: Sun, 29 Nov 2026 14:31:34 +0000
Message-ID: <595057.patch.6a0f604edcd2@nixpkgs.nixlore.dev>
In-Reply-To: <595057@nixpkgs.nixlore.dev>
References: <595057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595057/commits/6a0f604edcd227367989924185fe29b35c5679a7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/na/nanosaur2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/nanosaur2/package.nix b/pkgs/by-name/na/nanosaur2/package.nix
index 247ff4671678..e3b9bc976aa0 100644
--- a/pkgs/by-name/na/nanosaur2/package.nix
+++ b/pkgs/by-name/na/nanosaur2/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  SDL2,
+  sdl3,
   libGL,
   cmake,
   makeWrapper,
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "nanosaur2";
-  version = "2.1.0-unstable-2023-05-21";
+  version = "2.1.0-unstable-2025-12-07";
 
   src = fetchFromGitHub {
     owner = "jorio";
     repo = "nanosaur2";
-    rev = "72d93ed08148d81aa89bab511a9650d7b929d4c7";
-    hash = "sha256-1AvM2KTQB9aUYB0e/7Y6h18yQvzsxMOgGkF9zPgTzFo=";
+    rev = "56cac5bc849a8eb90b3fa84e3826b2cadc1d4855";
+    hash = "sha256-9ZPM+Sz5vZE95yD7RPlZlIIFO8juWPTOwAU6W3LUVZs=";
     fetchSubmodules = true;
   };
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     makeWrapper
   ];
   buildInputs = [
-    SDL2
+    sdl3
     libGL
   ];
 
