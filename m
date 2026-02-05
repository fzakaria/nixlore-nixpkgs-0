From: "Hektor Misplon" <hektor.misplon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.anthropic.claude-code: 2.1.25 -> 2.1.32
Date: Thu, 05 Feb 2026 18:46:47 +0000
Message-ID: <487379.patch.3571d4fe163d@nixpkgs.nixlore.dev>
In-Reply-To: <487379@nixpkgs.nixlore.dev>
References: <487379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487379/commits/3571d4fe163d059ede7edfe342b3db00fa54a5ba
X-GitHub-Login: hektor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/anthropic.claude-code/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 7ce5e1474f52..fb56b9e07fb9 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "claude-code";
     publisher = "anthropic";
-    version = "2.1.25";
-    hash = "sha256-9x9wDngiHfjUHTsUEraF7pUjbHlmcT7VotiPV9bPwIo=";
+    version = "2.1.32";
+    hash = "sha256-bbhx7P0TmvTLf7+M+mhTErq95qS5WedU8b6GaxV3vrM=";
   };
 
   postInstall = ''
