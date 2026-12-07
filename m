From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-desktop: 0.19.0 -> 0.20.0
Date: Mon, 07 Dec 2026 18:18:24 +0000
Message-ID: <598865.patch.c6b99b708356@nixpkgs.nixlore.dev>
In-Reply-To: <598865@nixpkgs.nixlore.dev>
References: <598865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598865/commits/c6b99b708356124e9c7dc71833a93e628e75c7a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop/CHANGELOG.md
(cherry picked from commit dca1c7492375f93629794db3c0d435e83bfa7d39)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 269dea140d97..2978f2627084 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -26,7 +26,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
-  version = "0.19.0";
+  version = "0.20.0";
 
   __structuredAttrs = true;
 
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       git -C $out rev-parse --short HEAD > $out/.git_head
       rm -rf $out/.git
     '';
-    hash = "sha256-baGrmj9XpqINTTxp0SxQGmucIEdM3dpC5X0pP82jFqI=";
+    hash = "sha256-Ir091WAyqsZdYMqx6aGsc4XP3nCoDmNkoQ1FVhnNNSA=";
   };
 
   postPatch = ''
@@ -63,10 +63,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-snCaZtx4PVot+zo7iH8mLBLEzoGEb+wCfpKzoygXzlU=";
+    hash = "sha256-8dJYWm/UPp8YusejRzbrK4F8Fngt0J3ConNsy1Tlu5U=";
   };
 
-  cargoHash = "sha256-FhbXqjG5J3wfsN/XTyrhXa2ToYO3QcpWia5WvACikw4=";
+  cargoHash = "sha256-25XlymGBeOFzVMQi7yeVf/cf8ms06Rtn1Co49Ck7Sw0=";
 
   cargoRoot = "desktop";
   buildAndTestSubdir = "desktop";
