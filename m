From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-agave: 4.2.0 -> 4.2.2
Date: Mon, 17 Aug 2026 10:15:23 +0000
Message-ID: <553600.patch.23d7e7e40c11@nixpkgs.nixlore.dev>
In-Reply-To: <553600@nixpkgs.nixlore.dev>
References: <553600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553600/commits/23d7e7e40c114b7461e2886e4f36356559bdccf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solana-agave/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
index 05d09a562e57..7f2b8f6a8403 100644
--- a/pkgs/by-name/so/solana-agave/package.nix
+++ b/pkgs/by-name/so/solana-agave/package.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solana-agave";
-  version = "4.2.0";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "anza-xyz";
     repo = "agave";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZbC4RENDG9QmThv8yFKa4Zlh1eaFHgh/GLIHA0ecn7w=";
+    hash = "sha256-d3L5ow6hKT0MbPEXE0tPUrVxEN/jxj+jRSAbp8T1Lu8=";
   };
 
-  cargoHash = "sha256-lW5ufveAj1nqg2p5OLiPNwtnmEcxbXSda1LRLcWbeVQ=";
+  cargoHash = "sha256-HbT4tmwgh47iR5NRMc5P7t1uGtXitgJNoAK9a/ykcYY=";
 
   nativeBuildInputs = [
     installShellFiles
