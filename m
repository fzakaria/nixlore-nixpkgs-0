From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: 2.1.321 -> 2.1.322
Date: Wed, 11 Nov 2026 06:42:46 +0000
Message-ID: <586581.patch.709d195e029f@nixpkgs.nixlore.dev>
In-Reply-To: <586581@nixpkgs.nixlore.dev>
References: <586581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586581/commits/709d195e029fda7bdeaa658fe105fb2718ab5778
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
index 4f08d850a66b..792e8ec24f74 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-vfvWddc6wsTzcqJWKnFE4s+u2nFIgFK049xTy9/1pcA=";
+          hash = "sha256-5y+nUr4ZNdkzOXwYvbqDrj1KZ+x2zeWoQuh+Wh1aHPQ=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-6xT45uIs55a5fIHrkRfTH8sPGiEiUl0zFgrYzXDsNgk=";
+          hash = "sha256-VUOUMsqp8y1W6YSLcsqjCC3GlFdnd+uH1jiMn8WZ/9w=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-lYZ6s5FzSBd6QyKzZM7jgz4Dx8PJD4Jaz+VAqlD4cAo=";
+          hash = "sha256-e+RLTR6Di2aujjX3YFxpmVfEwIyhSkobPQGlgHCRW4M=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.321";
+      version = "2.1.322";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
