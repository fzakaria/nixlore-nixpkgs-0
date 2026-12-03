From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.334 -> 2.1.335
Date: Thu, 03 Dec 2026 19:10:50 +0000
Message-ID: <597173.patch.e5cbe37c3539@nixpkgs.nixlore.dev>
In-Reply-To: <597173@nixpkgs.nixlore.dev>
References: <597173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597173/commits/e5cbe37c3539584fadbb0fd9aaae0d8f56c2a624
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 674c1967ff9d..0d238604c84d 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-b75eqE0A7tr21kw1AMk/KOjMR2DfJUN9O/DKCtvLZ+8=";
+          hash = "sha256-qakCLzSLSssvMofUJjxg7K18HEXIy/TiOK567pTfYYo=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-Arfg/He4lfj9b39L65NjIW+1im+m5Q5cnzVY8Y4j8Bk=";
+          hash = "sha256-lCA0xm/0RhxDl4qBWD6l3Q2uJzVp2kM/tqGHIUnkf5Y=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-QmeZDs8VaJe9omdBg1VgvA8wDd/IsO8s3CjEbGtZuEw=";
+          hash = "sha256-2TD+DYHd+6K46bFBaTDaEtauLZN7UbG/hItruYq0ZmI=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.334";
+      version = "2.1.335";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
