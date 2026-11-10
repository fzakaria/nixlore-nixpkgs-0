From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] vscode-extensions.vscode-icons-team.vscode-icons: fix updateScript
Date: Tue, 10 Nov 2026 05:35:26 +0000
Message-ID: <585926.patch.a7279f802630@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/a7279f80263045cfde0a3e50594868e2e9108076
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 .../extensions/vscode-icons-team.vscode-icons/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix b/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
index d5ff476819f0..6e8e0f43bcab 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
@@ -63,7 +63,7 @@ vscode-utils.buildVscodeExtension (finalAttrs: {
   passthru = {
     vsix = finalAttrs.src;
     updateScript = nix-update-script {
-      attrPath = "vscode-extensions.kilocode.kilo-kode.vsix";
+      attrPath = "vscode-extensions.vscode-icons-team.vscode-icons.vsix";
     };
   };
 
