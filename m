From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phoenixd: 0.9.2 -> 0.9.3
Date: Sat, 17 Oct 2026 03:10:57 +0000
Message-ID: <575103.patch.1cff7f3fcba1@nixpkgs.nixlore.dev>
In-Reply-To: <575103@nixpkgs.nixlore.dev>
References: <575103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575103/commits/1cff7f3fcba1936a5e1e39f49bd0e124a3a34a62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phoenixd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ph/phoenixd/package.nix b/pkgs/by-name/ph/phoenixd/package.nix
index 1c5368803d2c..bd04854b1645 100644
--- a/pkgs/by-name/ph/phoenixd/package.nix
+++ b/pkgs/by-name/ph/phoenixd/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phoenixd";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src =
     let
@@ -27,9 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/ACINQ/phoenixd/releases/download/v${finalAttrs.version}/phoenixd-${finalAttrs.version}-${suffix}.zip";
       hash = selectSystem {
-        aarch64-darwin = "sha256-FfAYa4XW3339z7Qa/zNuWmT2aw6cgGgg5ZeNaa0rLk4=";
-        x86_64-linux = "sha256-yMpNOAEUqmnz/0DsD45jJxjxwSUqAgGNHqBcVBmW2VI=";
-        aarch64-linux = "sha256-7hm3AMb56nJzk6oR3JkWEBEaWw58TeGCSda9qhiOz+k=";
+        aarch64-darwin = "sha256-wtlRNxeQMc67RYRUOpDaHi+qBVC9mXOAoYKSqfvF2gU=";
+        x86_64-linux = "sha256-Tu+I8QZ/jT04yeiHemkOBMrvGPagBxVpU+e3TMJQgbI=";
+        aarch64-linux = "sha256-RUAMCYHsjR4+8ziJGVzlYEz52e1oKlwhDh5wLNa9588=";
       };
     };
 
