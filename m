From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontc: 0.6.0 -> 2.0.1
Date: Fri, 13 Nov 2026 18:41:48 +0000
Message-ID: <587798.patch.7741e27cf5dc@nixpkgs.nixlore.dev>
In-Reply-To: <587798@nixpkgs.nixlore.dev>
References: <587798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587798/commits/7741e27cf5dca4285c596b5324cd50e62bfb279a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 0ce9a14fa52d..b39bfda2b999 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fontc";
-  version = "0.6.0";
+  version = "2.0.1";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-TjbhVkhoIoyp6A33v/QVaNLoHxB5whT/gOlehQTUKxM=";
+    hash = "sha256-3iOuzQ3zzWYlsliyQmS6C3wD2lSaedzBbFRybvVC91M=";
   };
 
-  cargoHash = "sha256-FLvEgIFgLE++59j5LeCRC4ptgRhAiDF7hani4Yh8kn0=";
+  cargoHash = "sha256-6MIz4W+o0EU2ZMyu7DLQPB09+2g/brN1pmij12HKn+E=";
 
   # skip `cargo test` because source code from crates.io doesn't include necessary resources for testing
   doCheck = false;
