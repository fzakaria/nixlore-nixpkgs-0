From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxyromon: 0.24.0 -> 0.25.0
Date: Sat, 14 Nov 2026 00:46:21 +0000
Message-ID: <587915.patch.980587d61b7f@nixpkgs.nixlore.dev>
In-Reply-To: <587915@nixpkgs.nixlore.dev>
References: <587915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587915/commits/980587d61b7f11c5c8362f7430eb72aa7ada72e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxyromon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxyromon/package.nix b/pkgs/by-name/ox/oxyromon/package.nix
index 42fb8fbbcb2c..277066ec5a75 100644
--- a/pkgs/by-name/ox/oxyromon/package.nix
+++ b/pkgs/by-name/ox/oxyromon/package.nix
@@ -23,7 +23,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxyromon";
-  version = "0.24.0";
+  version = "0.25.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "alucryd";
     repo = "oxyromon";
     tag = finalAttrs.version;
-    hash = "sha256-xx3V+rwgvZdocTz6GU3mm3SlUJt2HNf2NNlIYO1J6zs=";
+    hash = "sha256-sxNtfaj6cZsxkKbeZoBL1hU0GZCPToODZNN+XjUhQtI=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  cargoHash = "sha256-P86umWTojzUzGyuVEz7qtZw5BUI2WxJBYdIFF5kr03Q=";
+  cargoHash = "sha256-cSWsJUP2Zw0bS77+5//XxtpO+e0SIO+k266C53BBXJU=";
 
   # Requires internet access
   doCheck = false;
