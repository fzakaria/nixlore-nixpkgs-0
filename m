From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-show-asm: 0.2.63 -> 0.2.64
Date: Mon, 02 Nov 2026 09:29:36 +0000
Message-ID: <582157.patch.8869427a9f82@nixpkgs.nixlore.dev>
In-Reply-To: <582157@nixpkgs.nixlore.dev>
References: <582157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582157/commits/8869427a9f821f715cd9e2a29d9a791e4aeedce0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-show-asm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-show-asm/package.nix b/pkgs/by-name/ca/cargo-show-asm/package.nix
index e389494666fd..afe266fd6aca 100644
--- a/pkgs/by-name/ca/cargo-show-asm/package.nix
+++ b/pkgs/by-name/ca/cargo-show-asm/package.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-show-asm";
-  version = "0.2.63";
+  version = "0.2.64";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-kKzgzov6IgTVGjIe15IDrcdea2PpCDrEeV1q9HlUnQ4=";
+    hash = "sha256-yfabjZIaEFTVFbXuu4DMjBEKeo5W897PolTWqtCDDtg=";
   };
 
-  cargoHash = "sha256-YsOBLdiJLiXQ4e5LIjfnod4+8YteiG3+cyYRdlnnIiA=";
+  cargoHash = "sha256-fP1yfJzeMZ4ssFXW+5mlZcDxv4zbgYHG5Ain8yO5pi4=";
 
   nativeBuildInputs = [
     installShellFiles
