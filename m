From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.rocq-prover.vsrocq: disable auto updates
Date: Wed, 09 Dec 2026 13:11:34 +0000
Message-ID: <599824.patch.6a442162dc17@nixpkgs.nixlore.dev>
In-Reply-To: <599824@nixpkgs.nixlore.dev>
References: <599824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599824/commits/6a442162dc17a2394c9dda92b6b052f44dde5173
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it did not respect the joint update requirement.

Assisted-by: Copilot with Claude Sonnet 5
---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 75f7a8d276e5..fff8aeafd776 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4092,7 +4092,7 @@ let
           publisher = "rocq-prover";
           name = "vsrocq";
           # When updating the version here, also update the language server vsrocq-language-server
-          version = "2.5.0";
+          version = "2.5.0"; # nixpkgs-update: no auto update
           hash = "sha256-05YrIKtZRmEjs+QSzsCyIxajRmSLgoCkNUDti+w97Fw=";
         };
         meta = {
