From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.yzane.markdown-pdf: 1.5.0 -> 2.0.1
Date: Wed, 15 Apr 2026 09:24:29 +0000
Message-ID: <510237.patch.11ebe42ea2bf@nixpkgs.nixlore.dev>
In-Reply-To: <510237@nixpkgs.nixlore.dev>
References: <510237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510237/commits/11ebe42ea2bf64651928b92328aea251893fb2e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/yzane.markdown-pdf/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
index 8022813e9931..c17d08d1d351 100644
--- a/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
@@ -10,8 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "markdown-pdf";
     publisher = "yzane";
-    version = "1.5.0";
-    hash = "sha256-aiifZgHXC4GUEbkKAbLc0p/jUZxp1jF/J1Y/KIyvLIE=";
+    version = "2.0.1";
+    hash = "sha256-XykOUbCiTVtfmp5H9UC4gFPBxmrIJR7jv9VvLljOSM0=";
   };
   nativeBuildInputs = [
     jq
