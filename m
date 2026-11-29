From: "Louis" <louis.doudies@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updaye inkycap 26.10.8 -> 26.11.4
Date: Sun, 29 Nov 2026 18:26:12 +0000
Message-ID: <595164.patch.a20c11b89457@nixpkgs.nixlore.dev>
In-Reply-To: <595164@nixpkgs.nixlore.dev>
References: <595164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595164/commits/a20c11b89457a8c4facaaacf950088a0c7b7825b
X-GitHub-Login: scoured21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inkycap/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
index 2327c3f8f566..d760412be877 100644
--- a/pkgs/by-name/in/inkycap/package.nix
+++ b/pkgs/by-name/in/inkycap/package.nix
@@ -28,7 +28,7 @@ assert (builtins.compareVersions requiredTinymistVersion tinymist.version) <= 0;
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inkycap";
-  version = "26.10.8";
+  version = "26.11.4";
   __structuredAttrs = true;
 
   src = fetchFromForgejo {
@@ -36,13 +36,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "InkyCap";
     repo = "app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9+VvDR9bq2PD4n6k2eGN/9g8EpXpiT5402gRaP4ZuLc=";
+    hash = "sha256-F6uNfhQw0YzkdhGw0deWN3ne58i2cVGv2rgcvTBVXOI=";
   };
 
   cargoRoot = "src-tauri";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-RiIKrRH71DDo2dy0EdXys/CB7wM3hLYCb+FZRl8Lsv8=";
+    hash = "sha256-QyqANZusbzRbTJ4Cx0mXJRYKrN23qjoYztfmdG+oNqs=";
   };
   buildAndTestSubdir = "src-tauri";
 
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pname = "inkycap-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-MAFqX8nNW9qFAQp/db0k1OUULwlT8AtP0COz/N6r8qY=";
+    npmDepsHash = "sha256-XLMtCoXD07DXrAf451KeYCz8lnsfgd/ZEK14I3Pz0hk=";
 
     # The npm hook installs with `npm ci --ignore-scripts`, so the
     # postinstall script (patch-package) never runs. Apply the patches
