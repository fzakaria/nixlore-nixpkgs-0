From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 1.31.0 -> 1.32.0
Date: Wed, 09 Dec 2026 19:36:05 +0000
Message-ID: <599994.patch.8f66865c9b64@nixpkgs.nixlore.dev>
In-Reply-To: <599994@nixpkgs.nixlore.dev>
References: <599994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599994/commits/8f66865c9b64e530dbe54858c80612440d0aa29f
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 2c386e940dd2..8b55d77477a1 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -103,7 +103,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "1.31.0";
+  version = "1.32.0";
 
   outputs = [
     "out"
@@ -116,7 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N5fSdfhz9Hc1gzy/klAR6Q62X5t9kTg/8HLat7+waok=";
+    hash = "sha256-qE0c3XmFmE1HZdWqkMZG3AYCSdBaevOcGfd5xtK7lx4=";
   };
 
   postPatch = ''
@@ -139,7 +139,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
   '';
 
-  cargoHash = "sha256-NYIc4ZTSOxMTb8/owOkQHLTU7PAtD8FQi8tLcKDxK2Q=";
+  cargoHash = "sha256-hUQpODR8jx4zdh/ThjywGYwnkZ229TNIpuXRwuIRNwU=";
 
   __structuredAttrs = true;
 
