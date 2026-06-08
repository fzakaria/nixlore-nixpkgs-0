From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions.gruntfuggly.todo-tree: adopt
Date: Mon, 08 Jun 2026 22:55:14 +0000
Message-ID: <529696.patch.e42efda306eb@nixpkgs.nixlore.dev>
In-Reply-To: <529696@nixpkgs.nixlore.dev>
References: <529696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529696/commits/e42efda306ebc7ae691c413a6d2c395b15484819
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/gruntfuggly.todo-tree/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix b/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix
index 6a2f5e60e722..de4af97c8dd5 100644
--- a/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix
@@ -12,5 +12,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   };
   meta = {
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sandarukasa
+    ];
   };
 }
