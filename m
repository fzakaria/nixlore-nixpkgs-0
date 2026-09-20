From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-rdme: 2.2.2 -> 2.2.3
Date: Sun, 20 Sep 2026 21:05:57 +0000
Message-ID: <565345.patch.4f8dc74fee82@nixpkgs.nixlore.dev>
In-Reply-To: <565345@nixpkgs.nixlore.dev>
References: <565345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565345/commits/4f8dc74fee82476ee6d544eb6375b55c7b4c064f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-rdme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-rdme/package.nix b/pkgs/by-name/ca/cargo-rdme/package.nix
index 4564572922dd..dbac4fd13612 100644
--- a/pkgs/by-name/ca/cargo-rdme/package.nix
+++ b/pkgs/by-name/ca/cargo-rdme/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-rdme";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Bj4NStDf3MOy2+nqqZU1FDDHE2/2WjeAuLjw/d+dplk=";
+    hash = "sha256-jkbG/TUgi73tqjGy5kKPewdG5PKVyF9diZIu6pGBelk=";
   };
 
-  cargoHash = "sha256-ZxY9i7MB7SFE9CaMS0WY4GfpPlC6TUNQRYQuvP6PCbA=";
+  cargoHash = "sha256-GCYhf127B1ke3mdHyqGuunYkoLR39ySl9L4Bv6JYmS8=";
 
   meta = {
     description = "Cargo command to create the README.md from your crate's documentation";
