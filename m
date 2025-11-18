From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hyprtoolkit: 0.1.1 -> 0.3.0
Date: Tue, 18 Nov 2025 17:24:45 +0000
Message-ID: <462946.patch.d9c4b9894ec0@nixpkgs.nixlore.dev>
In-Reply-To: <462946@nixpkgs.nixlore.dev>
References: <462946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462946/commits/d9c4b9894ec0278ac9810b1cdd4e995bd88e67da
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprtoolkit/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprtoolkit/package.nix b/pkgs/by-name/hy/hyprtoolkit/package.nix
index f59f1aa4bda3..62e3eb0a6068 100644
--- a/pkgs/by-name/hy/hyprtoolkit/package.nix
+++ b/pkgs/by-name/hy/hyprtoolkit/package.nix
@@ -8,6 +8,7 @@
   wayland-scanner,
   aquamarine,
   cairo,
+  gtest,
   hyprgraphics,
   hyprlang,
   hyprutils,
@@ -24,13 +25,13 @@
 
 gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprtoolkit";
-  version = "0.1.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprtoolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SjZAlFpZ/ZpYXj59toamF4qx5rC8RP0U/yEsPVniyI8=";
+    hash = "sha256-M+mlYKvzqW+TSoJ4MH9U+HcFoUmWc1etiXehyLEVB2M=";
   };
 
   nativeBuildInputs = [
@@ -43,6 +44,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     aquamarine
     cairo
+    gtest
     hyprgraphics
     hyprlang
     hyprutils
