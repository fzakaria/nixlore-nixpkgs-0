From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.333 -> 2.1.334
Date: Wed, 02 Dec 2026 06:43:15 +0000
Message-ID: <596450.patch.a15cff184f40@nixpkgs.nixlore.dev>
In-Reply-To: <596450@nixpkgs.nixlore.dev>
References: <596450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596450/commits/a15cff184f40ab7931d5771981771e6acfce49c2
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
index d6dc6bdd0e56..674c1967ff9d 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-gDbNgfhXayq/uc0bTpNqOHsaLPxYH5IvmoAvtPV8+Tk=";
+          hash = "sha256-b75eqE0A7tr21kw1AMk/KOjMR2DfJUN9O/DKCtvLZ+8=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-cRh+NbvDltBnXLJlf6w5PcscaFiUVuFweexdWWEa/z4=";
+          hash = "sha256-Arfg/He4lfj9b39L65NjIW+1im+m5Q5cnzVY8Y4j8Bk=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-VT7EXGfyFP/V9c4WnLrfEO214gbQZDPvJzZ7jcr0fuI=";
+          hash = "sha256-QmeZDs8VaJe9omdBg1VgvA8wDd/IsO8s3CjEbGtZuEw=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.333";
+      version = "2.1.334";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
