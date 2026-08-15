From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-parallel: 1.23.0 -> 1.24.0
Date: Sat, 15 Aug 2026 19:57:32 +0000
Message-ID: <553090.patch.f59c48079697@nixpkgs.nixlore.dev>
In-Reply-To: <553090@nixpkgs.nixlore.dev>
References: <553090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553090/commits/f59c48079697ec6438800065567b804d381b61c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-parallel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
index cb7aa7b0ceff..51d3fdd22986 100644
--- a/pkgs/by-name/ru/rust-parallel/package.nix
+++ b/pkgs/by-name/ru/rust-parallel/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-parallel";
-  version = "1.23.0";
+  version = "1.24.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "aaronriekenberg";
     repo = "rust-parallel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-quLvYnYhu8ZkUT/7v/WjwMLxDlvYcj3hlIYPkv1xogg=";
+    hash = "sha256-W0NW4+4mcDn8Z6fHjcaxmSM8kFLzGfyCLXhXYd5LRdE=";
   };
 
-  cargoHash = "sha256-m2Galjkr7iFO+s0vYaYAeM5Xrvls6vNVReTbLUUo44I=";
+  cargoHash = "sha256-DRGIzRectmZibUobnxP3yNq1fhldjXGHBfFkGzi5mwU=";
 
   checkInputs = [ bashNonInteractive ];
 
