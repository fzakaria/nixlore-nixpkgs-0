From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tally: 1.0.79 -> 1.0.80
Date: Fri, 23 Oct 2026 02:48:08 +0000
Message-ID: <577635.patch.1cf16f9d50c1@nixpkgs.nixlore.dev>
In-Reply-To: <577635@nixpkgs.nixlore.dev>
References: <577635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577635/commits/1cf16f9d50c165c8ecb2e7cef2b9044dd367d549
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tally/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tally/package.nix b/pkgs/by-name/ca/cargo-tally/package.nix
index e2e976b68da5..34f43e979128 100644
--- a/pkgs/by-name/ca/cargo-tally/package.nix
+++ b/pkgs/by-name/ca/cargo-tally/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tally";
-  version = "1.0.79";
+  version = "1.0.80";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-XY921UD++Wod7+ypUvmwjTUNEzduZLGtDEbcFUWPKxo=";
+    hash = "sha256-VdqjXqHn922SnIYz6DKgyIzYHNDo9X2KMJ0Ub299Jcc=";
   };
 
-  cargoHash = "sha256-HQKUw78IlivSHtRvra/YToyVzF4vK4aWCmU6da0nC3g=";
+  cargoHash = "sha256-GPThHZUfj6xSohgkMniHm7lTYNlsgQRdJ7tcBKTNk2I=";
 
   meta = {
     description = "Graph the number of crates that depend on your crate over time";
