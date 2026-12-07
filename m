From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.336 -> 2.1.337
Date: Mon, 07 Dec 2026 06:46:05 +0000
Message-ID: <598634.patch.df3312acaadc@nixpkgs.nixlore.dev>
In-Reply-To: <598634@nixpkgs.nixlore.dev>
References: <598634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598634/commits/df3312acaadc3d500579cf81cd16ca6cb680d8ce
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
index 63754fd58609..93b7205e0032 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-Vi8LKGdh6BDovk8l4dJ4rURqXZ05f1sX6FE3v43hTnQ=";
+          hash = "sha256-MTxILmQuMcPj+bme4nQEaOwH08WgA12ziQDoolOyjcM=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-Rf/a0O4fmaePnYCUuvsz4kwUZ1uXDNsp0qCgaStsZPk=";
+          hash = "sha256-RoPXZ2ojR1lapVBlwmTjRjgCgqn1SYanBeKZaXMkT3o=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-GRGtzBV51EQ2/2+CP9e9RGqXEadv7nexHg7kJrLunXY=";
+          hash = "sha256-qKHOJpcF29UC8og7NoAeg5vOsQ+LKStZUAbLWnxUwzc=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.336";
+      version = "2.1.337";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
