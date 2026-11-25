From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.331 -> 2.1.332
Date: Wed, 25 Nov 2026 06:44:41 +0000
Message-ID: <592860.patch.e137a4632408@nixpkgs.nixlore.dev>
In-Reply-To: <592860@nixpkgs.nixlore.dev>
References: <592860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592860/commits/e137a4632408b15443e62d8493461530fe42098d
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 86e40702404e..da842c4064f9 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-Y+qXw4jRf09KWsVyDUCbZvnXR8G7R55eCnhK+M+1+qE=";
+          hash = "sha256-bOVAP7LU448KLQzmg+FYX3Ad2E2N0FDeVjEdm+xa2mE=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-eOwugzSqpdsYvLkMt/wdDvsN2rrMXk/qQG0dacCRG7o=";
+          hash = "sha256-VF2/30TYmdE3Z/VhrWoX13j8Isa4q7bkNGObfW4u+Xc=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-3QN4kFnAxvDHYFBl5jEmGxlqKO+9iXp05VB3m2EYGNo=";
+          hash = "sha256-ZF4WWxkok/UHIVy5pb+9YoFi8ou9/MlOSD8qDFU16aU=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.331";
+      version = "2.1.332";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
