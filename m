From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tally: 1.0.82 -> 1.0.83
Date: Mon, 07 Dec 2026 00:55:14 +0000
Message-ID: <598532.patch.2ff5451f61bf@nixpkgs.nixlore.dev>
In-Reply-To: <598532@nixpkgs.nixlore.dev>
References: <598532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598532/commits/2ff5451f61bf7d4bb0a70267d990df6a30616e19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tally/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tally/package.nix b/pkgs/by-name/ca/cargo-tally/package.nix
index 4a2a70adc0a4..6b154ecf2123 100644
--- a/pkgs/by-name/ca/cargo-tally/package.nix
+++ b/pkgs/by-name/ca/cargo-tally/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tally";
-  version = "1.0.82";
+  version = "1.0.83";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-5eG8SaNjNq2jFOoclu8DI9HtPGS9DZWaMittYxLRKZg=";
+    hash = "sha256-JRj+14al0hFBT9Rs3QWHeLD13ZewN+hW5L7LMHHPCLA=";
   };
 
-  cargoHash = "sha256-PC2FrHc7WYzZdZGuH9SLQy86X/dG/aREWtjFs62CtaM=";
+  cargoHash = "sha256-oJ5PKLaq6vE9epszj6fECMrld3JdrFQhBomW6mDE3GE=";
 
   meta = {
     description = "Graph the number of crates that depend on your crate over time";
