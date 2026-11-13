From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-show-asm: 0.2.64 -> 0.2.65
Date: Fri, 13 Nov 2026 18:36:42 +0000
Message-ID: <587797.patch.4705668f2c0d@nixpkgs.nixlore.dev>
In-Reply-To: <587797@nixpkgs.nixlore.dev>
References: <587797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587797/commits/4705668f2c0d43db8ee9b86c4a5e5cffea373ca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-show-asm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-show-asm/package.nix b/pkgs/by-name/ca/cargo-show-asm/package.nix
index afe266fd6aca..39852978733f 100644
--- a/pkgs/by-name/ca/cargo-show-asm/package.nix
+++ b/pkgs/by-name/ca/cargo-show-asm/package.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-show-asm";
-  version = "0.2.64";
+  version = "0.2.65";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-yfabjZIaEFTVFbXuu4DMjBEKeo5W897PolTWqtCDDtg=";
+    hash = "sha256-zFKzWDbMHTPbW4eZNeM3z+I2hwpBkr94zS8ZeMQkJDk=";
   };
 
-  cargoHash = "sha256-fP1yfJzeMZ4ssFXW+5mlZcDxv4zbgYHG5Ain8yO5pi4=";
+  cargoHash = "sha256-gmNHBG08L0HVDqI7DO6e1nMn/zjurnDVX9YtcF2eld8=";
 
   nativeBuildInputs = [
     installShellFiles
