From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] vscode-extensions.github.copilot-chat: update license
Date: Thu, 20 Nov 2025 01:53:26 +0000
Message-ID: <463351.patch.0aa344b5dba2@nixpkgs.nixlore.dev>
In-Reply-To: <463351@nixpkgs.nixlore.dev>
References: <463351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463351/commits/0aa344b5dba24dabca2bb5fb76be3a0450166654
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dec02ea8d53378d750259076eedda93f1422ac7c)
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
