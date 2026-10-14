From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.rocq-prover.vsrocq: disable auto updates
Date: Wed, 14 Oct 2026 08:44:59 +0000
Message-ID: <573940.patch.7c4b9d58b884@nixpkgs.nixlore.dev>
In-Reply-To: <573940@nixpkgs.nixlore.dev>
References: <573940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573940/commits/7c4b9d58b88422ff019f0f6ba565a4afd7e67ade
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it did not respect the joint update requirement.

Assisted-by: Copilot with Claude Sonnet 5
---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index cc9346e4d214..762b681c8ecc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4053,7 +4053,7 @@ let
           publisher = "rocq-prover";
           name = "vsrocq";
           # When updating the version here, also update the language server vsrocq-language-server
-          version = "2.5.0";
+          version = "2.5.0"; # nixpkgs-update: no auto update
           hash = "sha256-05YrIKtZRmEjs+QSzsCyIxajRmSLgoCkNUDti+w97Fw=";
         };
         meta = {
