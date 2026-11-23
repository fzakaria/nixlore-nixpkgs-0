From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-mobile2: 0.22.5 -> 0.23.0
Date: Mon, 23 Nov 2026 02:23:56 +0000
Message-ID: <591943.patch.71fae1a44f2c@nixpkgs.nixlore.dev>
In-Reply-To: <591943@nixpkgs.nixlore.dev>
References: <591943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591943/commits/71fae1a44f2cdb54ad90a016399a8e0743be4cd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-mobile2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-mobile2/package.nix b/pkgs/by-name/ca/cargo-mobile2/package.nix
index d1aa9b09aad4..f28ec05c4968 100644
--- a/pkgs/by-name/ca/cargo-mobile2/package.nix
+++ b/pkgs/by-name/ca/cargo-mobile2/package.nix
@@ -10,20 +10,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-mobile2";
-  version = "0.22.5";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "tauri-apps";
     repo = "cargo-mobile2";
     rev = "cargo-mobile2-v${finalAttrs.version}";
-    hash = "sha256-OQDfnzanXI9ddvuo7YYyz7uRQxr52CnqfXaKEKfZ+6o=";
+    hash = "sha256-BcnvMoBnSPJWf3BH/hJPZaxP3gWqTYHi70RRsIbIhFA=";
   };
 
   # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
   # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
   # sourceRoot = "${src.name}/tooling/cli";
 
-  cargoHash = "sha256-G1WrOLVEIanXjcfoBfOXDlmPN/bIsWHpFGNUS6Gi7yk=";
+  cargoHash = "sha256-LPCGTLqDI8phAulZN1zbl1KE9+33hV2ENQQjb8oDS9k=";
 
   buildInputs = [ openssl ];
   nativeBuildInputs = [
