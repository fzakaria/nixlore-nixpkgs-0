From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebook: 0.3.43 -> 0.4.1
Date: Fri, 20 Nov 2026 07:50:15 +0000
Message-ID: <590759.patch.c945d823f8b7@nixpkgs.nixlore.dev>
In-Reply-To: <590759@nixpkgs.nixlore.dev>
References: <590759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590759/commits/c945d823f8b79e43bc92c7c5b4a8b7dcd713e0c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
index e4773590de06..727f74b030df 100644
--- a/pkgs/by-name/co/codebook/package.nix
+++ b/pkgs/by-name/co/codebook/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codebook";
-  version = "0.3.43";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "blopker";
     repo = "codebook";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DR3x+DdkmdO6FW6lV5TtiLhtxmQTgWpNnLaX4yJ5kLE=";
+    hash = "sha256-sh4yfV7sdQc/dQ1UCb3FvOZYFj5B/1dz0Dn/tCCI14E=";
   };
 
   buildAndTestSubdir = "crates/codebook-lsp";
-  cargoHash = "sha256-RG2slCQ2RUBt5+6DdLxAwBm0J9kzgtIthNP8jPfRqME=";
+  cargoHash = "sha256-oT/ymDXXB1p2tv8faInzPSW97pac3zGxaiZVbUqtais=";
 
   env = {
     CARGO_PROFILE_RELEASE_LTO = "fat";
