From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype-onnx: 1.1.0 -> 1.1.1
Date: Thu, 15 Oct 2026 21:14:42 +0000
Message-ID: <574611.patch.a84d746b9c9f@nixpkgs.nixlore.dev>
In-Reply-To: <574611@nixpkgs.nixlore.dev>
References: <574611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574611/commits/a84d746b9c9f3f21818476746b8ed39a8c285806
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxtype/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 75c02daf2d74..eb062659facc 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -57,7 +57,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voxtype";
-  version = "1.1.0";
+  version = "1.1.1";
 
   __structuredAttrs = true;
 
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "peteonrails";
     repo = "voxtype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zw7Up84IdNv6p8Ae7VnBDuCC/smYHCpMB7C2aN1ZXyc=";
+    hash = "sha256-7Djbq7nUIqL3afCEYKnPWtRnx4jXBvhY4iA1m/4w8Ak=";
   };
 
   # The lock file pins openvino-genai to a git fork whose openvino-sys crate
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # built here, so resolve it from crates.io instead.
   cargoPatches = [ ./openvino-genai-from-crates-io.patch ];
 
-  cargoHash = "sha256-z3mPi/FPJtxErjMn2pqO8Gon+y0CntJw1b5pskMKhIs=";
+  cargoHash = "sha256-/3EINM6XjftYdi8B2/WQ+62vhOC/wX4x156IjXLmNv8=";
 
   buildFeatures =
     [ ]
