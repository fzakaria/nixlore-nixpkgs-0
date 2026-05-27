From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.yzane.markdown-pdf: 2.0.1 -> 2.1.0
Date: Wed, 27 May 2026 15:28:00 +0000
Message-ID: <524895.patch.abde2d14045f@nixpkgs.nixlore.dev>
In-Reply-To: <524895@nixpkgs.nixlore.dev>
References: <524895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524895/commits/abde2d14045fdf24299824ab0638272722efca8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/yzane.markdown-pdf/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
index c17d08d1d351..74ee2d473471 100644
--- a/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
@@ -10,8 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "markdown-pdf";
     publisher = "yzane";
-    version = "2.0.1";
-    hash = "sha256-XykOUbCiTVtfmp5H9UC4gFPBxmrIJR7jv9VvLljOSM0=";
+    version = "2.1.0";
+    hash = "sha256-3N4de2jgLbBlDGouFU7XoH4ElL9En9+2ZprMqoL03/E=";
   };
   nativeBuildInputs = [
     jq
