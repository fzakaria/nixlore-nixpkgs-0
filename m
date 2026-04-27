From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yoshi47.selection-path-copier: fix `meta.changelog`
Date: Mon, 27 Apr 2026 21:38:27 +0000
Message-ID: <514212.patch.5b33605764f3@nixpkgs.nixlore.dev>
In-Reply-To: <514212@nixpkgs.nixlore.dev>
References: <514212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514212/commits/5b33605764f3c34eeac769a7fc35d85608ace855
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/yoshi47.selection-path-copier/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix b/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
index bef7f62efedc..a309d6d7ddc9 100644
--- a/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
@@ -15,7 +15,7 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
     description = "Copy file paths with line numbers, code snippets, and GitHub permalinks in multiple formats";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=yoshi47.selection-path-copier";
     homepage = "https://github.com/yoshi47/selection-path-copier";
-    changelog = "https://github.com/yoshi47/selection-path-copier/releases/tag/release/v${finalAttrs.version}";
+    changelog = "https://github.com/yoshi47/selection-path-copier/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aduh95 ];
   };
