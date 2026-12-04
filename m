From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.334 -> 2.1.336
Date: Fri, 04 Dec 2026 07:02:07 +0000
Message-ID: <597371.patch.90bd7e03fd9a@nixpkgs.nixlore.dev>
In-Reply-To: <597371@nixpkgs.nixlore.dev>
References: <597371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597371/commits/90bd7e03fd9a83e1aed96a799bca2de3d9576468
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
index 674c1967ff9d..63754fd58609 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-b75eqE0A7tr21kw1AMk/KOjMR2DfJUN9O/DKCtvLZ+8=";
+          hash = "sha256-Vi8LKGdh6BDovk8l4dJ4rURqXZ05f1sX6FE3v43hTnQ=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-Arfg/He4lfj9b39L65NjIW+1im+m5Q5cnzVY8Y4j8Bk=";
+          hash = "sha256-Rf/a0O4fmaePnYCUuvsz4kwUZ1uXDNsp0qCgaStsZPk=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-QmeZDs8VaJe9omdBg1VgvA8wDd/IsO8s3CjEbGtZuEw=";
+          hash = "sha256-GRGtzBV51EQ2/2+CP9e9RGqXEadv7nexHg7kJrLunXY=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.334";
+      version = "2.1.336";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
