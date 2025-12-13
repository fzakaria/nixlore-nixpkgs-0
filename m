From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tuliprox: fix bindgen cli version
Date: Sat, 13 Dec 2025 17:08:32 +0000
Message-ID: <470495.patch.0a197942abf9@nixpkgs.nixlore.dev>
In-Reply-To: <470495@nixpkgs.nixlore.dev>
References: <470495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470495/commits/0a197942abf9b53713aaecc640145e3c8737c37c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ce58f5726aad5c59cb57fa14179e7adc6402850)
---
 pkgs/by-name/tu/tuliprox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
index 5a1f1e47c853..0b5cab8ec578 100644
--- a/pkgs/by-name/tu/tuliprox/package.nix
+++ b/pkgs/by-name/tu/tuliprox/package.nix
@@ -7,7 +7,7 @@
   ffmpeg,
   which,
   rustc,
-  wasm-bindgen-cli_0_2_104,
+  wasm-bindgen-cli_0_2_105,
   trunk,
   binaryen,
   dart-sass,
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     ffmpeg
     which
-    wasm-bindgen-cli_0_2_104
+    wasm-bindgen-cli_0_2_105
     trunk
     rustc.llvmPackages.lld
     binaryen
