From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontc: 0.6.0 -> 1.0.0
Date: Tue, 08 Sep 2026 09:36:22 +0000
Message-ID: <561215.patch.d12e68b0f3ce@nixpkgs.nixlore.dev>
In-Reply-To: <561215@nixpkgs.nixlore.dev>
References: <561215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561215/commits/d12e68b0f3ce4abf12a5567a81380ee618cf5902
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 0ce9a14fa52d..b628d57bdb73 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fontc";
-  version = "0.6.0";
+  version = "1.0.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-TjbhVkhoIoyp6A33v/QVaNLoHxB5whT/gOlehQTUKxM=";
+    hash = "sha256-lM6PgEcO+4pOhU+KNDmw8lilhTrT2di7FcRkMwkvCfo=";
   };
 
-  cargoHash = "sha256-FLvEgIFgLE++59j5LeCRC4ptgRhAiDF7hani4Yh8kn0=";
+  cargoHash = "sha256-do9oFs55bwwEA+cJyNlELJE8/k+xamE5xMtli+xy3/k=";
 
   # skip `cargo test` because source code from crates.io doesn't include necessary resources for testing
   doCheck = false;
