From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-translation-layer: 0-unstable-2026-01-19 -> 0-unstable-2026-07-30; art-standalone: 0-unstable-2025-10-09 -> 0-unstable-2026-08-03; bionic-translation: 0-unstable-2025-11-25 -> 0-unstable-2026-08-03
Date: Thu, 06 Aug 2026 04:07:15 +0000
Message-ID: <549743.patch.1baf8929fa41@nixpkgs.nixlore.dev>
In-Reply-To: <549743@nixpkgs.nixlore.dev>
References: <549743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549743/commits/1baf8929fa41e3d072eeadbaa54214b63ab5f0cb
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-translation-layer/package.nix | 6 +++---
 pkgs/by-name/ar/art-standalone/package.nix            | 6 +++---
 pkgs/by-name/bi/bionic-translation/package.nix        | 6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
index 3f35e2d9e911..818f927ceb60 100644
--- a/pkgs/by-name/an/android-translation-layer/package.nix
+++ b/pkgs/by-name/an/android-translation-layer/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation {
   pname = "android-translation-layer";
-  version = "0-unstable-2026-01-19";
+  version = "0-unstable-2026-07-30";
 
   src = fetchFromGitLab {
     owner = "android_translation_layer";
     repo = "android_translation_layer";
-    rev = "bfcfb696d83c9769e1d99d3cb0d7a5908fe3c767";
-    hash = "sha256-BTVduEJhKEOFhqoG0lgqlcg2x4k9RWABURj2nQECaek=";
+    rev = "cf2c759fa93330f45df6107dcf8984cf49b29c64";
+    hash = "sha256-+TTntAnE/5j/FhGcdXRui3/p/sfkc83CKNdBf9Yage0=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ar/art-standalone/package.nix b/pkgs/by-name/ar/art-standalone/package.nix
index cb7c5904a462..e7f3c1987147 100644
--- a/pkgs/by-name/ar/art-standalone/package.nix
+++ b/pkgs/by-name/ar/art-standalone/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "art-standalone";
-  version = "0-unstable-2025-10-09";
+  version = "0-unstable-2026-08-03";
 
   src = fetchFromGitLab {
     owner = "android_translation_layer";
     repo = "art_standalone";
-    rev = "e78bf68917bcaaf58fef3960cd88793b3b7f39cc";
-    hash = "sha256-0r6Ap41AMSHhZpMJ5QoWiGGcHPj35et4kiA20xs9uLs=";
+    rev = "66a5d9079b159e9c5819bfeef4a6fff6a5f32719";
+    hash = "sha256-4dRKghsPP8XLCcCe6bQDzJVlggBdFWe3l2/ge35HIXA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/bi/bionic-translation/package.nix b/pkgs/by-name/bi/bionic-translation/package.nix
index 28d6aafc38b9..ba0d36b0317c 100644
--- a/pkgs/by-name/bi/bionic-translation/package.nix
+++ b/pkgs/by-name/bi/bionic-translation/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bionic-translation";
-  version = "0-unstable-2025-11-25";
+  version = "0-unstable-2026-08-03";
 
   src = fetchFromGitLab {
     owner = "android_translation_layer";
     repo = "bionic_translation";
-    rev = "5c31d4366fbb0af70690e72e5a861e7b44ffb1ef";
-    hash = "sha256-dlHjx6+yymvIjDEs2TZexZUIUz32iKD0r+H4AJ89xig=";
+    rev = "484b1b05795784a5a57dbd4ffad21a3e680a33b2";
+    hash = "sha256-43VJPhN8/J/pJr8mdV9/n+hrVZLzh7aQhAJ8cT53BHc=";
   };
 
   nativeBuildInputs = [
