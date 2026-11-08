From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.hashicorp.terraform: 2.40.0 -> 2.40.1
Date: Sun, 08 Nov 2026 03:11:11 +0000
Message-ID: <584814.patch.daecbbe81b03@nixpkgs.nixlore.dev>
In-Reply-To: <584814@nixpkgs.nixlore.dev>
References: <584814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584814/commits/daecbbe81b034835bac2af333b5e8bbc71658ef8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/hashicorp.terraform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
index d2d5e0995972..55ecb3dfb52e 100644
--- a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
@@ -11,8 +11,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "terraform";
     publisher = "hashicorp";
-    version = "2.40.0";
-    hash = "sha256-PXcKAo8YgF3f5If0uNNMEm6nmFQ+7w0IKx6qBmyZA8w=";
+    version = "2.40.1";
+    hash = "sha256-AhR6jo9xNFG0H/tXgUikb/4B8CDb1C5bQJ932PsXmFs=";
   };
 
   postInstall = ''
