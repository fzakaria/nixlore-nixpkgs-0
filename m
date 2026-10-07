From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stremio-linux-shell: 1.2.1 -> 1.2.2
Date: Wed, 07 Oct 2026 21:40:32 +0000
Message-ID: <571512.patch.ea26ab7c9448@nixpkgs.nixlore.dev>
In-Reply-To: <571512@nixpkgs.nixlore.dev>
References: <571512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571512/commits/ea26ab7c9448abd2d216410c7d45b83a73570a47
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Stremio/stremio-linux-shell/compare/v1.2.1...v1.2.2
Changelog: https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.2.2
(cherry picked from commit 77487a79abff89e44e7d6055b2e56ed499afafc6)
---
 pkgs/by-name/st/stremio-linux-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index c278d0d01a8a..19ef84f82d6d 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -27,7 +27,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stremio-linux-shell";
-  version = "1.2.1";
+  version = "1.2.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -36,10 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Stremio";
     repo = "stremio-linux-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lViVembyM9W/GY4v4RwBVBg5AKTG98K25L8FVjouWYs=";
+    hash = "sha256-QQ+aAJWvU6yGfGQX9eP4vlRo+CMewiWrEfFo14SHiFQ=";
   };
 
-  cargoHash = "sha256-dnGE//4SUO5xwudMqdE98w/teirTj7Q6xLycWH05WJ8=";
+  cargoHash = "sha256-Xx2oIM9Ytlclury1wAULUbZFnJ6BC12nKU9I3HdeaEQ=";
 
   patches = [
     ./out-path.patch
