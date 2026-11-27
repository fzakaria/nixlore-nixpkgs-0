From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tally: 1.0.81 -> 1.0.82
Date: Fri, 27 Nov 2026 00:20:25 +0000
Message-ID: <593919.patch.61d8403b8b3d@nixpkgs.nixlore.dev>
In-Reply-To: <593919@nixpkgs.nixlore.dev>
References: <593919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593919/commits/61d8403b8b3dce60896ef87151c8631f38433272
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tally/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tally/package.nix b/pkgs/by-name/ca/cargo-tally/package.nix
index 03c2f6b35c13..4a2a70adc0a4 100644
--- a/pkgs/by-name/ca/cargo-tally/package.nix
+++ b/pkgs/by-name/ca/cargo-tally/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tally";
-  version = "1.0.81";
+  version = "1.0.82";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-PDRqmAkLPuYA8x09Kg7aaQxDA6beBBsSnEI7Ko9Bfh8=";
+    hash = "sha256-5eG8SaNjNq2jFOoclu8DI9HtPGS9DZWaMittYxLRKZg=";
   };
 
-  cargoHash = "sha256-t62WDLBjkP7EkO/AdkMkGnRoq60SdtfiU2qrBDbKVWI=";
+  cargoHash = "sha256-PC2FrHc7WYzZdZGuH9SLQy86X/dG/aREWtjFs62CtaM=";
 
   meta = {
     description = "Graph the number of crates that depend on your crate over time";
