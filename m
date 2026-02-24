From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.anthropic.claude-code: 2.1.49 -> 2.1.52
Date: Tue, 24 Feb 2026 15:09:20 +0000
Message-ID: <493686.patch.5c27698ede6c@nixpkgs.nixlore.dev>
In-Reply-To: <493686@nixpkgs.nixlore.dev>
References: <493686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493686/commits/5c27698ede6c1d611bbe5d24e040e6871e73a54a
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
---
 .../vscode/extensions/anthropic.claude-code/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 9a32fe550626..2519ae1fff83 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "claude-code";
     publisher = "anthropic";
-    version = "2.1.49";
-    hash = "sha256-9WwA1TUM/h8kLoZV/ukh/4s3w9DnJ/cVAxypz4jlj6A=";
+    version = "2.1.52";
+    hash = "sha256-sptHpJmSLb63eIZ5OdskY0aMLZEmdczYIpunNBuGIeo=";
   };
 
   postInstall = ''
