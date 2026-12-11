From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.337 -> 2.1.345
Date: Fri, 11 Dec 2026 05:39:50 +0000
Message-ID: <600637.patch.b4841e0fda96@nixpkgs.nixlore.dev>
In-Reply-To: <600637@nixpkgs.nixlore.dev>
References: <600637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600637/commits/b4841e0fda96163531cefeb54c0b42572302969d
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
index 93b7205e0032..f481f0eb7064 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-MTxILmQuMcPj+bme4nQEaOwH08WgA12ziQDoolOyjcM=";
+          hash = "sha256-sTLLoe9u+8qYo+ZRyEHC6M4/hP6XGXnlh8LGeb8vkeM=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-RoPXZ2ojR1lapVBlwmTjRjgCgqn1SYanBeKZaXMkT3o=";
+          hash = "sha256-PyKwx3QIZuXj4y/ErBto9Ge+DCzA9WhrW2N2X/TQrps=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-qKHOJpcF29UC8og7NoAeg5vOsQ+LKStZUAbLWnxUwzc=";
+          hash = "sha256-XXaYF+0hz+azPiVXoa/IjO2Wr0nHL6FGNUnP+QY/dHU=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.337";
+      version = "2.1.345";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
