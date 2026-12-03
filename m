From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-tools: 1.263.0 -> 1.264.0
Date: Thu, 03 Dec 2026 02:10:07 +0000
Message-ID: <596888.patch.d3c7c30003b2@nixpkgs.nixlore.dev>
In-Reply-To: <596888@nixpkgs.nixlore.dev>
References: <596888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596888/commits/d3c7c30003b27f5c4201f318fa209451a5c0e666
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-tools/package.nix b/pkgs/by-name/wa/wasm-tools/package.nix
index 91c14fc1748e..03e60c4ce187 100644
--- a/pkgs/by-name/wa/wasm-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-tools/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasm-tools";
-  version = "1.263.0";
+  version = "1.264.0";
 
   __structuredAttrs = true;
 
@@ -16,14 +16,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "bytecodealliance";
     repo = "wasm-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MKmtn55REBz67dHpVMoQ0fSLjgjYVGWqqt4xSKzYO/Q=";
+    hash = "sha256-Kn7vDaS4SECCvm4oz2DAr0y1jiJG++BihViyC4FDAiY=";
     fetchSubmodules = true;
   };
 
   # Disable cargo-auditable until https://github.com/rust-secure-code/cargo-auditable/issues/124 is solved.
   auditable = false;
 
-  cargoHash = "sha256-mN72YRWZA9O9szFbbqpBIMCYgwvBN6AT834tGIJWqPk=";
+  cargoHash = "sha256-RernDyWPSZF8fqwgx4/2VkvU1mHsTZngehQAOQEJlOc=";
   cargoBuildFlags = [
     "--package"
     "wasm-tools"
