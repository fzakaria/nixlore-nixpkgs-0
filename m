From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bootimage: 0.10.3 -> 0.10.5
Date: Mon, 24 Aug 2026 21:13:56 +0000
Message-ID: <556215.patch.6610a7b6d565@nixpkgs.nixlore.dev>
In-Reply-To: <556215@nixpkgs.nixlore.dev>
References: <556215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556215/commits/6610a7b6d565732a690624ffb20f203b6124ed39
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bootimage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bootimage/package.nix b/pkgs/by-name/ca/cargo-bootimage/package.nix
index 56610bbf1482..a397fc257246 100644
--- a/pkgs/by-name/ca/cargo-bootimage/package.nix
+++ b/pkgs/by-name/ca/cargo-bootimage/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootimage";
-  version = "0.10.3";
+  version = "0.10.5";
 
   src = fetchFromGitHub {
     owner = "rust-osdev";
     repo = "bootimage";
     rev = "v${finalAttrs.version}";
-    sha256 = "12p18mk3l473is3ydv3zmn6s7ck8wgjwavllimcpja3yjilxm3zg";
+    sha256 = "sha256-Q/9T+6JZPfPV3DvMqNkFHow6gBpbk3HQcbfuTaAxwHo=";
   };
 
-  cargoHash = "sha256-CkFJHW7yrIJi/KMGJgyhnLTMkrxnDwO3X4M1aml9cuM=";
+  cargoHash = "sha256-UylacTDWZVkoyAA7fDsX1v+8TMnynIIfE3v+vxDXxyY=";
 
   meta = {
     description = "Creates a bootable disk image from a Rust OS kernel";
