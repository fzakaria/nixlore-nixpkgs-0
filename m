From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tally: 1.0.80 -> 1.0.81
Date: Wed, 04 Nov 2026 04:00:37 +0000
Message-ID: <582978.patch.6057351d1304@nixpkgs.nixlore.dev>
In-Reply-To: <582978@nixpkgs.nixlore.dev>
References: <582978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582978/commits/6057351d130439c8c707e07f8f1a02294e43ff22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tally/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tally/package.nix b/pkgs/by-name/ca/cargo-tally/package.nix
index f672bbe62b68..03c2f6b35c13 100644
--- a/pkgs/by-name/ca/cargo-tally/package.nix
+++ b/pkgs/by-name/ca/cargo-tally/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tally";
-  version = "1.0.80";
+  version = "1.0.81";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-VdqjXqHn922SnIYz6DKgyIzYHNDo9X2KMJ0Ub299Jcc=";
+    hash = "sha256-PDRqmAkLPuYA8x09Kg7aaQxDA6beBBsSnEI7Ko9Bfh8=";
   };
 
-  cargoHash = "sha256-GPThHZUfj6xSohgkMniHm7lTYNlsgQRdJ7tcBKTNk2I=";
+  cargoHash = "sha256-t62WDLBjkP7EkO/AdkMkGnRoq60SdtfiU2qrBDbKVWI=";
 
   meta = {
     description = "Graph the number of crates that depend on your crate over time";
