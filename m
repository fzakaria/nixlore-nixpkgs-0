From: "GGG" <github@ggg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.ms-dotnettools.csdevkit: drop ggg as maintainer
Date: Sun, 05 Apr 2026 20:15:44 +0000
Message-ID: <507050.patch.1a4d446578f9@nixpkgs.nixlore.dev>
In-Reply-To: <507050@nixpkgs.nixlore.dev>
References: <507050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507050/commits/1a4d446578f96e9faf8eb3f6f4de7f10de3fee3a
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-dotnettools.csdevkit/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
index 7d6d5dca8190..a04cc834c334 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
@@ -134,7 +134,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     description = "Official Visual Studio Code extension for C# from Microsoft";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-dotnettools.csdevkit";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ ggg ];
+    maintainers = [ ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
