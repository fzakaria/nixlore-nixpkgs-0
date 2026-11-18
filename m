From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.326 -> 2.1.327
Date: Wed, 18 Nov 2026 06:45:06 +0000
Message-ID: <589772.patch.c4df337d309c@nixpkgs.nixlore.dev>
In-Reply-To: <589772@nixpkgs.nixlore.dev>
References: <589772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589772/commits/c4df337d309c6afc587496b5b9904ac8cb112cb8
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
index 593b558aa1ee..2e8c49099dd6 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-LfDvg/v9xCeO8j8OKg8BE8lNduPR1A6ot8DCOYONaDE=";
+          hash = "sha256-/O6Z3ctCdbB1/GuIBxM6GyoD3kIkIOX6JMHa2bXulEA=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-hajYXNhhwE8dL3rnNTdlAQB2MjOIjG7fa64FoVb97sA=";
+          hash = "sha256-V4LGszJVdFyZvGKy5mtDuOIyl+KkYHVHOoI2HlhnDKY=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-qaHS4LQ+QmD7Hl4I52jicbMJHWU2b+o4cPavFWhxfhM=";
+          hash = "sha256-QGmSEukUYYSTVkQfy3zJfrKs85UVsh4awKWCDFL8JeU=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.326";
+      version = "2.1.327";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
