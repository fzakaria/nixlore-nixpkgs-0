From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_kotlin{-native}:_2.2.0_=E2=86=92_2.2.10?=
Date: Thu, 14 Aug 2025 13:21:44 +0000
Message-ID: <433664.patch.3e2b5ba8d323@nixpkgs.nixlore.dev>
In-Reply-To: <433664@nixpkgs.nixlore.dev>
References: <433664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433664/commits/3e2b5ba8d323b7be1a34874abc24b417db616ca1
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/default.nix | 4 ++--
 pkgs/development/compilers/kotlin/native.nix  | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
index eac6c5d7c62b..cfb200b4d283 100644
--- a/pkgs/development/compilers/kotlin/default.nix
+++ b/pkgs/development/compilers/kotlin/default.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kotlin";
-  version = "2.2.0";
+  version = "2.2.10";
 
   src = fetchurl {
     url = "https://github.com/JetBrains/kotlin/releases/download/v${finalAttrs.version}/kotlin-compiler-${finalAttrs.version}.zip";
-    sha256 = "sha256-GttvGlhFugqlpZ5BLkTI5AUja5V94aloNhnx3KOxaTI=";
+    sha256 = "sha256-MC0djmceXDIH5u1i/xH7VVRipijiKhFYJU3Kr35zlLw";
   };
 
   propagatedBuildInputs = [ jre ];
diff --git a/pkgs/development/compilers/kotlin/native.nix b/pkgs/development/compilers/kotlin/native.nix
index 1de6ca3064f3..f2c66c0a84df 100644
--- a/pkgs/development/compilers/kotlin/native.nix
+++ b/pkgs/development/compilers/kotlin/native.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin-native";
-  version = "2.1.0";
+  version = "2.2.10";
 
   src =
     let
@@ -27,9 +27,9 @@ stdenv.mkDerivation rec {
       getHash =
         arch:
         {
-          "macos-aarch64" = "sha256-FHXR5XA7B/fqox2GTIkCJ6BIaSKoufLY0yMLe2ZmoqM=";
-          "macos-x86_64" = "sha256-qXAnTdF9dkojOzb+vV08fZYYJUnQ43y8Yo0SxL6n2Ac=";
-          "linux-x86_64" = "sha256-5aAqD/ru6OGWitm+QGouXMNIc4xV8o4ltLWPc29t8P4=";
+          "macos-aarch64" = "sha256-lSoFbVvtIMejbSYhrDRNdvuFCdH8HLrX0+Yl9pz1hYE=";
+          "macos-x86_64" = "sha256-EZFTSzLUiDJWYeU9YmzzNqH+TdyDTZctRkC4dKQWFKo=";
+          "linux-x86_64" = "sha256-7Xcq8WSOrQbazlqw8WVFKo45VTgcJsOT1L6nanEQioE=";
         }
         .${arch};
     in
