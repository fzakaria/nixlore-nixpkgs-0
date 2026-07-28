From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sourcery.sourcery: 1.43.0 -> 1.44.0
Date: Tue, 28 Jul 2026 19:25:05 +0000
Message-ID: <546798.patch.c1406e0f58d2@nixpkgs.nixlore.dev>
In-Reply-To: <546798@nixpkgs.nixlore.dev>
References: <546798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546798/commits/c1406e0f58d2358aa12c477dfda80fe614af672b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/sourcery.sourcery/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix b/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
index 305f1123a1b8..a1ea8948b3b1 100644
--- a/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
@@ -13,18 +13,18 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   passthru.platformTable = {
     "x86_64-linux" = {
       arch = "linux-x64";
-      hash = "sha256-Oz4Buraof4yXIxGeKXIsDkvEQQ0Gzf/b5mdses1nHlo=";
+      hash = "sha256-zaMrQ0/w/gz3WW8/tVPBCPNAUookGs5yHLWjR3drZNE=";
     };
     "aarch64-darwin" = {
       arch = "darwin-arm64";
-      hash = "sha256-vMDB5zmdBNt3R5AkeuCYhxzW/rSGwM+wtU5K4v3ZU/U=";
+      hash = "sha256-fyfFyiuYwbtqChzTlfZ8E72ikQWOrlTAo7m9l9U/Eb8=";
     };
   };
 
   mktplcRef = {
     name = "sourcery";
     publisher = "sourcery";
-    version = "1.43.0";
+    version = "1.44.0";
   }
   // finalAttrs.passthru.platformTable.${system} or (throw "Unsupported platform ${system}");
 
