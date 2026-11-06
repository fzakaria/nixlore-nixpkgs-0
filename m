From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: 0.9.8 -> 0.10.0
Date: Fri, 06 Nov 2026 11:45:39 +0000
Message-ID: <583982.patch.a493e94a455e@nixpkgs.nixlore.dev>
In-Reply-To: <583982@nixpkgs.nixlore.dev>
References: <583982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583982/commits/a493e94a455e641fddba80b74c0c344083a52044
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handy/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index 138b0f9c61d6..86399188d086 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -56,7 +56,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "handy";
-  version = "0.9.8";
+  version = "0.10.0";
 
   __structuredAttrs = true;
 
@@ -64,11 +64,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cjpais";
     repo = "Handy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3j73ss9pwkcK4MfeNY/9PFp//Cbc0OSICDdlmHprSso=";
+    hash = "sha256-PnL2le8URBs4I3pv9DKh+JLDII20xtDkJEUJghLToXQ=";
   };
 
   cargoRoot = "src-tauri";
-  cargoHash = "sha256-I9OLUF96PgqdcYlycBICfl43rENkiyzZDLmtmnNX87A=";
+  cargoHash = "sha256-1ae7U/uEa11R0RC6nZthqBVsxojQsGduiiFQlIrHUZA=";
 
   nativeInstallInputs = [ jq ];
 
@@ -196,7 +196,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
-      --set WEBKIT_DISABLE_DMABUF_RENDERER 1
       --set ALSA_PLUGIN_DIR "${finalAttrs.passthru.alsaPluginDirectory}"
       # Disable the in-app updater
       --set HANDY_DISABLE_UPDATER 1
@@ -257,9 +256,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       outputHash =
         {
-          "x86_64-linux" = "sha256-sBrQToz8+tRTAQNZkSE0Ke5mZ0Sfagl8+IE/4VL990E=";
-          "aarch64-linux" = "sha256-Yp1OtXeY4abE4qFdG8K30D2M0fdbRmeQMzk0Y6BrZuw=";
-          "aarch64-darwin" = "sha256-AIxRev4JwrjRJQBnlknOH1QtZarjM9m9ICjB8bNL7Wk=";
+          "x86_64-linux" = "sha256-2RCuoJpQeg3JN4JqlKvzO4KMz6n7rNXnsb9IyWt9law=";
+          "aarch64-linux" = "sha256-HY3VLb3jt6OwPe8Cai7udn9qb1U6XoSxM/cenALEykk=";
+          "aarch64-darwin" = "sha256-p1a02DsBfFzmwjq8GYaU4Z2IpbzLtkDOzLnrUk++KSw=";
         }
         .${stdenv.hostPlatform.system};
 
