From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quiver-launcher-unwrapped: 4.2.0 -> 4.2.1
Date: Mon, 07 Dec 2026 00:47:39 +0000
Message-ID: <598525.patch.511b4293a1cb@nixpkgs.nixlore.dev>
In-Reply-To: <598525@nixpkgs.nixlore.dev>
References: <598525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598525/commits/511b4293a1cbec2694baf5146e22a73eb2c8b191
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
index eb618736d02b..be85837efa0e 100644
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
@@ -23,7 +23,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quiver-launcher-unwrapped";
-  version = "4.2.0";
+  version = "4.2.1";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tgeorgiadis";
     repo = "quiver-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HVyRBax5pBtlPDMalp8lNfxNIwrSd469NbAnrS5Y8X4=";
+    hash = "sha256-ss+xJzFCZuAfe+4Hu0yEGW4T+3fc/7BO8Q03bPPHcbc=";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-sQYIy5VxgJBfQPnOfXXBodlYuIJzMfsB3GpOgH9nuIU=";
+  cargoHash = "sha256-is7HvnctRkEGlqNFswb/zSoguVl/6JuCUCQU4lrW73Q=";
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=install::tests::installs_the_app_in_a_real_disk_image"
