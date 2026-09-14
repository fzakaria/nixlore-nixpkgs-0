From: "Che-0129" <yuto8664@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprtoolkit: 0.5.4 -> 0.6.0
Date: Mon, 14 Sep 2026 09:47:11 +0000
Message-ID: <563151.patch.914c2edc04aa@nixpkgs.nixlore.dev>
In-Reply-To: <563151@nixpkgs.nixlore.dev>
References: <563151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563151/commits/914c2edc04aafd94952e616a92ec85e923837717
X-GitHub-Login: Che-0129
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprtoolkit/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprtoolkit/package.nix b/pkgs/by-name/hy/hyprtoolkit/package.nix
index 603bcd17b984..a4653b944e27 100644
--- a/pkgs/by-name/hy/hyprtoolkit/package.nix
+++ b/pkgs/by-name/hy/hyprtoolkit/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   hyprwayland-scanner,
   wayland-scanner,
+  abseil-cpp,
   aquamarine,
   cairo,
   gtest,
@@ -25,13 +26,13 @@
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprtoolkit";
-  version = "0.5.4";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprtoolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gJSBj4Pd4e9nERAKo/qiHqDMpS2hBfyOI0uGCbbiML4=";
+    hash = "sha256-0rb1yZZ0PR4lRrXC2BdiMjGFttZe6MFQFSnx3wD4dko=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    abseil-cpp
     aquamarine
     cairo
     gtest
