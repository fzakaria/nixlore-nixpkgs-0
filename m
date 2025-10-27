From: "Colm Murphy" <colmmurphy016@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.rokoroku.vscode-theme-darcula: init at 1.2.3
Date: Mon, 27 Oct 2025 11:04:19 +0000
Message-ID: <456157.patch.06f1fed758f2@nixpkgs.nixlore.dev>
In-Reply-To: <456157@nixpkgs.nixlore.dev>
References: <456157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456157/commits/06f1fed758f23d7a5fe3383bd986759c60b3656c
X-GitHub-Login: colmmurphyxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release https://github.com/rokoroku/vscode-theme-darcula/commit/657baba5dc1d632daefe8e6130abcca550f0ea1f
---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 54f9f27ef5f1..ad3eaff55240 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3927,6 +3927,22 @@ let
 
       robocorp.robotframework-lsp = callPackage ./robocorp.robotframework-lsp { };
 
+      rokoroku.vscode-theme-darcula = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "vscode-theme-darcula";
+          publisher = "rokoroku";
+          version = "1.2.3";
+          hash = "sha256-tlI+3DyDPo9tTOVTrEHoOtVTnEYSjgu9wojTXmEvv4E=";
+        };
+        meta = {
+          description = "Theme extension for VS Code based on Darcula theme from Jetbrains IDEs";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=rokoroku.vscode-theme-darcula";
+          homepage = "https://github.com/rokoroku/vscode-theme-darcula";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.colm ];
+        };
+      };
+
       roman.ayu-next = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ayu-next";
