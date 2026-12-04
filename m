From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinymist: 0.15.12 -> 0.15.14
Date: Fri, 04 Dec 2026 19:17:19 +0000
Message-ID: <597614.patch.f3a2d3cd2962@nixpkgs.nixlore.dev>
In-Reply-To: <597614@nixpkgs.nixlore.dev>
References: <597614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597614/commits/f3a2d3cd2962a3b0889ad817db0e44e1ca9ab46b
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Myriad-Dreamin/tinymist/releases/tag/v0.15.14
Diff: https://github.com/Myriad-Dreamin/tinymist/compare/v0.15.12...v0.15.14
---
 .../vscode/extensions/myriad-dreamin.tinymist/default.nix   | 2 +-
 pkgs/by-name/ti/tinymist/package.nix                        | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
index ebb588b07dab..5cdb9cc4b341 100644
--- a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
@@ -11,7 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     name = "tinymist";
     publisher = "myriad-dreamin";
     inherit (tinymist) version;
-    hash = "sha256-TrddbBxI7hXYlurQGMX1tcb1NmlRDjMT35ixgRMZT9U=";
+    hash = "sha256-96bsvJR1f/6Pjv0mjqgFvPum0hvCpOz9USIU8rAYXYQ=";
   };
 
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
index af0232ecf600..e4f1dbd9f71d 100644
--- a/pkgs/by-name/ti/tinymist/package.nix
+++ b/pkgs/by-name/ti/tinymist/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tinymist";
   # Please update the corresponding vscode extension when updating
   # this derivation.
-  version = "0.15.12";
+  version = "0.15.14";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Myriad-Dreamin";
     repo = "tinymist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fz83+npEyqjld+j75SrtIUM3Noq6pHOfrqBcCbtbf50=";
+    hash = "sha256-GSVo8D9IX3WeYqtVOyA5Szo1w7j1mnu6fqeEmyzNuWw=";
   };
 
-  cargoHash = "sha256-zn4HwlGJVI8LhtNuW0P3kZ7g+TyT/sys+ud2zKsWs84=";
+  cargoHash = "sha256-PPw5JD2301CHDcN5lD6C/AQGYPfvgOJc5hcA3MjdXxI=";
 
   nativeBuildInputs = [
     installShellFiles
