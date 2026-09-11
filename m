From: "Hackcraft_" <hackcraft_@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dioxus-cli: bump wasm-bindgen to 0.2.127
Date: Fri, 11 Sep 2026 17:16:59 +0000
Message-ID: <562345.patch.27b10980dfa0@nixpkgs.nixlore.dev>
In-Reply-To: <562345@nixpkgs.nixlore.dev>
References: <562345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562345/commits/27b10980dfa04e92191b54182a0c8e8bc3f73e28
X-GitHub-Login: realhackcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxus-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index bd630a7e0025..e3c8ce89f150 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -9,7 +9,7 @@
   installShellFiles,
   makeWrapper,
   esbuild,
-  wasm-bindgen-cli_0_2_126,
+  wasm-bindgen-cli_0_2_127,
   testers,
   dioxus-cli,
   withTelemetry ? false,
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --suffix PATH : ${
         lib.makeBinPath [
           esbuild
-          wasm-bindgen-cli_0_2_126
+          wasm-bindgen-cli_0_2_127
         ]
       }
   '';
