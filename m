From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-clipboard-rs: 0.9.4 -> 0.9.5
Date: Mon, 02 Nov 2026 02:44:23 +0000
Message-ID: <582062.patch.7a41fc204d2b@nixpkgs.nixlore.dev>
In-Reply-To: <582062@nixpkgs.nixlore.dev>
References: <582062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582062/commits/7a41fc204d2b0d9d2584bc0614c9b39ff02fb750
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clipboard-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clipboard-rs/package.nix b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
index d0c7761a0087..7255152efcf6 100644
--- a/pkgs/by-name/wl/wl-clipboard-rs/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wl-clipboard-rs";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "YaLTeR";
     repo = "wl-clipboard-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7eJ4V0Wr71bdH5+Smc2KAaK06i2/YpJtlis+vqwUY5w=";
+    hash = "sha256-JfY/3hG5DduWGYePYh7IuA7FJ0pU1Ia1Bua9q91hOlI=";
   };
 
-  cargoHash = "sha256-NYVtztI5lYlRDNg2eNQyoEn7q43Yybdn2oq+srnVbeY=";
+  cargoHash = "sha256-b7EeY4og/K2fxRQ+Iuvk52Fx0ZNAL8NlZKo0o4cIDOg=";
 
   cargoBuildFlags = [
     "--package=wl-clipboard-rs"
