From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-tauri.gst-plugin: 0.0.1 -> 0.0.2
Date: Thu, 03 Dec 2026 00:13:34 +0000
Message-ID: <596864.patch.f70d550473c1@nixpkgs.nixlore.dev>
In-Reply-To: <596864@nixpkgs.nixlore.dev>
References: <596864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864/commits/f70d550473c12af571e3a5765a7ea013249561e3
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cargo-tauri/gst-plugin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
index c1e0565dcc6e..769138418e2a 100644
--- a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
+++ b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tauri-asset-gst-plugin";
-  version = "0.0.1";
+  version = "0.0.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tauri-apps";
     repo = "tauri-gstreamer-plugin";
     tag = "gst-plugin-tauri-v${finalAttrs.version}";
-    hash = "sha256-bn2CnMRIjgLytO0bHMoKnU/gnqfF8ye8fZPrRHibjwE=";
+    hash = "sha256-KgPRNncPrszHiT5jjKlWWcGRp3YQ3RH2DwYI5wfgflg=";
   };
 
-  cargoHash = "sha256-b0RcECJglSrjPe1FdSVUviaHIpoo89RkKRGXjLKAWJE=";
+  cargoHash = "sha256-TIfNIyL3hISx++sO+fqdnJKTPXnNiEr7SA0eZ4HDN10=";
 
   nativeBuildInputs = [
     pkg-config
