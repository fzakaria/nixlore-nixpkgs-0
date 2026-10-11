From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tally: 1.0.78 -> 1.0.79
Date: Sun, 11 Oct 2026 11:57:38 +0000
Message-ID: <572780.patch.a25e17af9f99@nixpkgs.nixlore.dev>
In-Reply-To: <572780@nixpkgs.nixlore.dev>
References: <572780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572780/commits/a25e17af9f99ef1f7e23849c12f59c86f6372fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tally/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tally/package.nix b/pkgs/by-name/ca/cargo-tally/package.nix
index 8da0d9960d99..e2e976b68da5 100644
--- a/pkgs/by-name/ca/cargo-tally/package.nix
+++ b/pkgs/by-name/ca/cargo-tally/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tally";
-  version = "1.0.78";
+  version = "1.0.79";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-+zAi4Cgfi7rO0OcWv50Y7q3NiebLrdaPUR/SFKerrRA=";
+    hash = "sha256-XY921UD++Wod7+ypUvmwjTUNEzduZLGtDEbcFUWPKxo=";
   };
 
-  cargoHash = "sha256-iYb2K70+jVJTdS65bZmcxE4eJstcqtx10NisU7NaW/Q=";
+  cargoHash = "sha256-HQKUw78IlivSHtRvra/YToyVzF4vK4aWCmU6da0nC3g=";
 
   meta = {
     description = "Graph the number of crates that depend on your crate over time";
