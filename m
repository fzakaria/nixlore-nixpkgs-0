From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] stardust-xr-*: update updateScript to point at stable
Date: Sat, 18 Jul 2026 08:41:38 +0000
Message-ID: <543162.patch.41b9cd13408b@nixpkgs.nixlore.dev>
In-Reply-To: <543162@nixpkgs.nixlore.dev>
References: <543162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543162/commits/41b9cd13408b957c82c9864724c0386aa5706c90
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85bd5348a6de432a4c018b81b34164520174a111)
---
 pkgs/by-name/st/stardust-xr-atmosphere/package.nix        | 4 +---
 pkgs/by-name/st/stardust-xr-flatland/package.nix          | 4 +---
 pkgs/by-name/st/stardust-xr-gravity/package.nix           | 4 +---
 pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix | 2 +-
 pkgs/by-name/st/stardust-xr-protostar/package.nix         | 4 +---
 5 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index c09dca12e65d..5c99b40077d5 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -26,9 +26,7 @@ rustPlatform.buildRustPackage {
       command = "atmosphere --version";
       version = "stardust-xr-atmosphere 0.4.0";
     };
-    updateScript = nix-update-script {
-      extraArgs = [ "--version=branch" ];
-    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
index 805f31d76b87..2603dcf906ad 100644
--- a/pkgs/by-name/st/stardust-xr-flatland/package.nix
+++ b/pkgs/by-name/st/stardust-xr-flatland/package.nix
@@ -20,9 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-oM4nQUEc3iq1x4uRp8Kw5WtE/L5b6VlLOfElMT9Tk98=";
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Flat window for Stardust XR";
diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index bf1e25fbbb36..c2d9525a33f6 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -18,9 +18,7 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-tkWY+dLFDnyir6d0supR3Z202p5i4UewY+J66mL1x/o=";
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Utility to launch apps and stardust clients at an offet";
diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
index 3bc4c25c6379..dd5f43beeba9 100644
--- a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
+++ b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     versionCheckHook
   ];
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Utilities that allow using non-spatial (e.g. keyboard and mouse) inputs in Stardust";
diff --git a/pkgs/by-name/st/stardust-xr-protostar/package.nix b/pkgs/by-name/st/stardust-xr-protostar/package.nix
index 361b607260a8..eae4f7f54cc5 100644
--- a/pkgs/by-name/st/stardust-xr-protostar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-protostar/package.nix
@@ -39,9 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=xdg::test_render_svg_to_png"
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Prototype application launchers for Stardust XR";
