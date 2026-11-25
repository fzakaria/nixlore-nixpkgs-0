From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tauri: enable structuredAttrs
Date: Wed, 25 Nov 2026 19:32:28 +0000
Message-ID: <593244.patch.5c3ece524620@nixpkgs.nixlore.dev>
In-Reply-To: <593244@nixpkgs.nixlore.dev>
References: <593244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593244/commits/5c3ece524620e42da3b2a34122c4f71ae65c69a1
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/gst-plugin.nix | 2 ++
 pkgs/by-name/ca/cargo-tauri/package.nix    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
index eab075081b9a..c1e0565dcc6e 100644
--- a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
+++ b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tauri-asset-gst-plugin";
   version = "0.0.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tauri-apps";
     repo = "tauri-gstreamer-plugin";
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index c2d085fa1ac4..0a949058639c 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -16,6 +16,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tauri";
   version = "2.12.6";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tauri-apps";
     repo = "tauri";
