From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trailbase: 0.32.2 -> 0.123.3
Date: Wed, 26 Aug 2026 15:19:13 +0000
Message-ID: <556759.patch.d9ea40005ccc@nixpkgs.nixlore.dev>
In-Reply-To: <556759@nixpkgs.nixlore.dev>
References: <556759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556759/commits/d9ea40005cccee32699e37742f9c8cf3ad1da095
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trailbase/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index 2ca06a58f780..5fddf84ed0d8 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -21,7 +21,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
-  version = "0.32.2";
+  version = "0.123.3";
 
   __structuredAttrs = true;
 
@@ -29,11 +29,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "trailbaseio";
     repo = "trailbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b+HtxTg9UN5uvix9FkzRnRr7eP6dLVGz0v8UPqeTqaM=";
+    hash = "sha256-M617YtAiagUV35iUhsD7elwU738GAEIWy+wbxD/Mi5s=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-RUbP49jXJj8UC2Sww0UlH8uyEpkshi2gewNqZ7XYeG4=";
+  cargoHash = "sha256-d6U4VzcctFyWclnuQZePCu6DLB79cWQZY9Mz9kDioeI=";
 
   patches = [ ./skip-pnpm-install.patch ];
 
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-ue2hqveVMWEIB9GUD3NCohPO2VW2G+17L/OqLhz6UeE=";
+    hash = "sha256-CaxLi1RZlx4MlPZzAGe1g/PBdZiWtHst0xQPGVlLbNk=";
   };
 
   # wasmtime's cargo-auditable build is broken:
