From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny{,-desktop}: 5.0.1 -> 5.0.2
Date: Wed, 09 Dec 2026 22:52:20 +0000
Message-ID: <600072.patch.e12b69a3bb27@nixpkgs.nixlore.dev>
In-Reply-To: <600072@nixpkgs.nixlore.dev>
References: <600072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600072/commits/e12b69a3bb273262178bd432bcc9b047af58dbf7
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cinnyapp/cinny/releases/tag/v5.0.2
Diff: https://github.com/cinnyapp/cinny/compare/v5.0.1...v5.0.2

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/ci/cinny-desktop/package.nix   | 6 +++---
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 4b01a358c000..6db8211f534b 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -21,18 +21,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cinny-desktop";
-  version = "5.0.1";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VuFYyUWVj6c3xzAfOkgpWcO+3cnu38/P3mIGtw1uFQ4=";
+    hash = "sha256-3Dsi7SC09hVovv/VX4OJ97pXvge15Gevnfg+0uQTBa4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src-tauri";
 
-  cargoHash = "sha256-oT8zrQIG2AoYWXz1STx6KFKWU+GS+N3YXyx37FbCp6c=";
+  cargoHash = "sha256-3FGOkBq+gZdWqqckvM7uAygX202KMXLjJrnvmgW+ns4=";
 
   postPatch =
     let
diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index 16a7c31b04e8..ca9f8129b31e 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -7,17 +7,17 @@
 buildNpmPackage (finalAttrs: {
   pname = "cinny-unwrapped";
   # Remember to update cinny-desktop when bumping this version.
-  version = "5.0.1";
+  version = "5.0.2";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PGwYdkfNgLtATIGMKMGvY1txD6Ux8diyF/Nd+RNcYJ4=";
+    hash = "sha256-xKZjBNrf5MXoqqMaE2W1pUeckDwSmD6IXDiFI8qnFHU=";
   };
 
-  npmDepsHash = "sha256-ghuuSkQS7X/Eykok2K0Q5u7cefK5F0O9IY2q1u6NxF8=";
+  npmDepsHash = "sha256-lKqTL/XJlCrpCdfwi8xvPnQ0XaCXalAgFhWEFRQrCvI=";
 
   # Skip rebuilding native modules since they're not needed for the web app
   npmRebuildFlags = [
