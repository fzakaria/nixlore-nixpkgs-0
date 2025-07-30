From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.github.copilot-chat: update license
Date: Wed, 30 Jul 2025 10:19:29 +0000
Message-ID: <429572.patch.dec02ea8d533@nixpkgs.nixlore.dev>
In-Reply-To: <429572@nixpkgs.nixlore.dev>
References: <429572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429572/commits/dec02ea8d53378d750259076eedda93f1422ac7c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/github.copilot-chat/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix b/pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix
index 5e13ab158115..d9d9cb24267c 100644
--- a/pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix
@@ -15,7 +15,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     description = "GitHub Copilot Chat is a companion extension to GitHub Copilot that houses experimental chat features";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=GitHub.copilot-chat";
     homepage = "https://github.com/features/copilot";
-    license = lib.licenses.unfree;
+    license = lib.licenses.mit;
     maintainers = [ lib.maintainers.laurent-f1z1 ];
   };
 }
