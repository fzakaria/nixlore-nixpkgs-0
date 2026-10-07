From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rinf_cli: 8.10.1 -> 8.11.0
Date: Wed, 07 Oct 2026 20:02:12 +0000
Message-ID: <571479.patch.8b1115d99a7c@nixpkgs.nixlore.dev>
In-Reply-To: <571479@nixpkgs.nixlore.dev>
References: <571479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571479/commits/8b1115d99a7ca23b1ef01ba67cbabffd50b0f927
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rinf_cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
index da62fb684284..669d0b1bc12b 100644
--- a/pkgs/by-name/ri/rinf_cli/package.nix
+++ b/pkgs/by-name/ri/rinf_cli/package.nix
@@ -5,17 +5,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rinf_cli";
-  version = "8.10.1";
+  version = "8.11.0";
 
   src = fetchFromGitHub {
     owner = "cunarist";
     repo = "rinf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4nTpAf+nkf1Y5VmJDZ8RwI+8W/szoDbcsZW3oHI/O/0=";
+    hash = "sha256-eYcKisEOkSH8RB+BHCBMgGbu4rswiFLq4+jNo/lRaHc=";
   };
   sourceRoot = "${finalAttrs.src.name}/rust_crate_cli";
 
-  cargoHash = "sha256-B7kbwGIr1p1X9xtNOOERVtVKi0kAncvIEQh4YSgqNTc=";
+  cargoHash = "sha256-POyL32SwjCjOaYKbsYmdhsX8ViRa00aQQaSuoB9+XW8=";
 
   meta = {
     description = "Framework for creating cross-platform Rust apps leveraging Flutter";
