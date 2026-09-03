From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sourcery.sourcery: 1.44.0 -> 1.46.0
Date: Thu, 03 Sep 2026 22:09:53 +0000
Message-ID: <559670.patch.2f60fced2fad@nixpkgs.nixlore.dev>
In-Reply-To: <559670@nixpkgs.nixlore.dev>
References: <559670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559670/commits/2f60fced2fadf57458c56b9da2cd0b6575398a62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/sourcery.sourcery/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix b/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
index a1ea8948b3b1..287132f66191 100644
--- a/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
@@ -13,18 +13,18 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   passthru.platformTable = {
     "x86_64-linux" = {
       arch = "linux-x64";
-      hash = "sha256-zaMrQ0/w/gz3WW8/tVPBCPNAUookGs5yHLWjR3drZNE=";
+      hash = "sha256-OCn+T/oHWtYW0gIPE3l/AUa8d+LHWNb1jf4+TjFQPpI=";
     };
     "aarch64-darwin" = {
       arch = "darwin-arm64";
-      hash = "sha256-fyfFyiuYwbtqChzTlfZ8E72ikQWOrlTAo7m9l9U/Eb8=";
+      hash = "sha256-urtw93AeoxJTH9c1B9FzHsPZJdJ/HdAd+tnxBUTJ2JU=";
     };
   };
 
   mktplcRef = {
     name = "sourcery";
     publisher = "sourcery";
-    version = "1.44.0";
+    version = "1.46.0";
   }
   // finalAttrs.passthru.platformTable.${system} or (throw "Unsupported platform ${system}");
 
