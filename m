From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.292 -> 2.1.293
Date: Wed, 07 Oct 2026 19:57:21 +0000
Message-ID: <571475.patch.4df4d9d99deb@nixpkgs.nixlore.dev>
In-Reply-To: <571475@nixpkgs.nixlore.dev>
References: <571475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571475/commits/4df4d9d99debaea447f16ac7243fdf0f6cc054c2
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
index 94301e779abb..45bcf4b2cf60 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-qZ1StdRA0AYBLek5/aYswcRSr/iZMHukng3dm/3dZ7w=";
+          hash = "sha256-xJUR3JQxN8g2UzXcOKHrqEDzwKE1YuYcL9Xfw12vsRg=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-No1hfKsxjmvUPk/XXsdcPNYfyr9I9LMPyvJNf4Mf/eQ=";
+          hash = "sha256-pBcLXimwTVBZhqgySQKRgDLixWaHmsYamNSWAJ+iY0w=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-7HiqTZPFpiDtoscAKbDG8lk1oLZp5MBMU119GiP+NU8=";
+          hash = "sha256-gfKgEWTAkxMilrcYogM0LPqUNTbhGV0UF5g92/KAhvI=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.292";
+      version = "2.1.293";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
