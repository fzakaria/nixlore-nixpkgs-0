From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxyromon: 0.25.0 -> 0.26.0
Date: Wed, 02 Dec 2026 05:19:39 +0000
Message-ID: <596430.patch.21d254093c1d@nixpkgs.nixlore.dev>
In-Reply-To: <596430@nixpkgs.nixlore.dev>
References: <596430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596430/commits/21d254093c1da944d491f9f5428e8e62bb5ca024
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxyromon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxyromon/package.nix b/pkgs/by-name/ox/oxyromon/package.nix
index 277066ec5a75..354d53dc96b4 100644
--- a/pkgs/by-name/ox/oxyromon/package.nix
+++ b/pkgs/by-name/ox/oxyromon/package.nix
@@ -23,7 +23,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxyromon";
-  version = "0.25.0";
+  version = "0.26.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "alucryd";
     repo = "oxyromon";
     tag = finalAttrs.version;
-    hash = "sha256-sxNtfaj6cZsxkKbeZoBL1hU0GZCPToODZNN+XjUhQtI=";
+    hash = "sha256-IQPCVds99GvNtlTSnDdxdTzy2jBoaEN8oV4eH50GXvE=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  cargoHash = "sha256-cSWsJUP2Zw0bS77+5//XxtpO+e0SIO+k266C53BBXJU=";
+  cargoHash = "sha256-HMwNKe5qvAJH1/QTxwBOmLkuDglZNKxl1mYKN5K9vAI=";
 
   # Requires internet access
   doCheck = false;
