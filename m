From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.anthropic.claude-code: 2.1.336 -> 2.1.337
Date: Sun, 06 Dec 2026 17:59:42 +0000
Message-ID: <598397.patch.2eb568c5845b@nixpkgs.nixlore.dev>
In-Reply-To: <598397@nixpkgs.nixlore.dev>
References: <598397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598397/commits/2eb568c5845b72927b550892022b23f371de63d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
