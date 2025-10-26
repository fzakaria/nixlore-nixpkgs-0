From: "Zaechus" <zaechus@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endless-sky: 0.10.14 -> 0.10.16
Date: Sun, 26 Oct 2025 01:15:58 +0000
Message-ID: <455681.patch.4a0b8d6ae826@nixpkgs.nixlore.dev>
In-Reply-To: <455681@nixpkgs.nixlore.dev>
References: <455681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455681/commits/4a0b8d6ae82613cef811caab7f6125cb9ca80bd9
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index dcca64a2730c..ea0ad87f3fef 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -3,9 +3,12 @@
   stdenv,
   fetchFromGitHub,
   SDL2,
+  libavif,
   libpng,
   libjpeg,
+  libogg,
   libX11,
+  flac,
   glew,
   openal,
   cmake,
@@ -17,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "endless-sky";
-  version = "0.10.14";
+  version = "0.10.16";
 
   src = fetchFromGitHub {
     owner = "endless-sky";
     repo = "endless-sky";
     tag = "v${version}";
-    hash = "sha256-/jW9TXmK2xgHUQe6H+WSCHPQthxvoNepdkdnOD3sXXo=";
+    hash = "sha256-QO7Yv8H7hvavyOG/G9+HZh+a7XlCAf7fyPlszvOF91M=";
   };
 
   patches = [
@@ -47,9 +50,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     SDL2
+    libavif
     libpng
     libjpeg
+    libogg
     libX11
+    flac
     glew
     openal
     libmad
