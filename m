From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup-toolchain-install-master: 1.12.1 -> 1.12.2
Date: Wed, 21 Oct 2026 23:01:22 +0000
Message-ID: <577095.patch.66c32c8e6eb3@nixpkgs.nixlore.dev>
In-Reply-To: <577095@nixpkgs.nixlore.dev>
References: <577095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577095/commits/66c32c8e6eb3d67c6f3f759bb5342b3da7a791e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustup-toolchain-install-master/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix b/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
index 4b656fdd70f3..8881737d13ad 100644
--- a/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
+++ b/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustup-toolchain-install-master";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "kennytm";
     repo = "rustup-toolchain-install-master";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oLd0NsnxXA1hupSkQAwI/lFXTktbQP5XsfkFX68+jAU=";
+    hash = "sha256-azZR+Sha/fScJbOlUwkkaugWtx91XH/ftpg3aQJiRY4=";
   };
 
-  cargoHash = "sha256-GLNBAhwi/veUS4W6nwcCOcefVbADv962U4OqyujrT5Y=";
+  cargoHash = "sha256-y0r23gf/Skwhkzunjf17m0gFHhdDOQSODNOHTWTVvxs=";
 
   patches = lib.optional stdenv.hostPlatform.isLinux (
     replaceVars ./0001-dynamically-patchelf-binaries.patch {
