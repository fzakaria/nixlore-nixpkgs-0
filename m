From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.quarto.quarto: 1.135.0 -> 1.137.0
Date: Sun, 06 Sep 2026 00:41:20 +0000
Message-ID: <560370.patch.24fa7ad11c51@nixpkgs.nixlore.dev>
In-Reply-To: <560370@nixpkgs.nixlore.dev>
References: <560370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560370/commits/24fa7ad11c517501cb7eab20dc0617d01ac4463a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/quarto.quarto/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
index a311b0c45648..14625d050318 100644
--- a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "quarto";
     publisher = "quarto";
-    version = "1.135.0";
-    hash = "sha256-KxdiW/WFQN7nCZhhB7wntChcv+VV3E8d5FfArCt+0KQ=";
+    version = "1.137.0";
+    hash = "sha256-huXW4duf8MbilHPlYMyMPxMd+s0Gv9BejE20PxcYsjo=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/quarto.quarto/changelog";
