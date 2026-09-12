From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] rauthy: pin verified 0.37.1 dependency hashes
Date: Sat, 12 Sep 2026 12:36:46 +0000
Message-ID: <562580.patch.7d69b3c1e143@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580/commits/7d69b3c1e143536953d754721562064cc29f92e2
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the exact-head npm and Cargo fixed-output results from hosted nixpkgs-review-gha run 37767360429, job 113300073961. Complete the release-update candidate for multi-platform package qualification; no build acceptance is inferred from the hash-preparation workflow.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 pkgs/by-name/ra/rauthy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index a6506e8d7898..34cf6a3bc05f 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -40,10 +40,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/frontend";
-    hash = lib.fakeHash;
+    hash = "sha256-BDXHpgQ0IXo+6EZv8AkclXOtwgYZl5F2u9xaHIrbc8s=";
   };
 
-  cargoHash = lib.fakeHash;
+  cargoHash = "sha256-uqJAfYL62R4GaDszaNloP3h1FNXZkxZfLAGBJk5zLmE=";
 
   preBuild = ''
     pushd src/wasm-modules
