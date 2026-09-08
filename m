From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.anthropic.claude-code: 2.1.263 -> 2.1.265
Date: Tue, 08 Sep 2026 21:16:06 +0000
Message-ID: <561423.patch.d863a59f19a9@nixpkgs.nixlore.dev>
In-Reply-To: <561423@nixpkgs.nixlore.dev>
References: <561423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561423/commits/d863a59f19a919284a1ec33afbf67dc788cf45b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 5cbe7b291d89..f53ab7ced81c 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-3DPl35wM8DZInVBpzhBQ+uUJaz7hNkEf0OQ0bI2JLBY=";
+          hash = "sha256-I5g/UEQAPjC9KccH74vsmoZfFW+OsSqBGsSfuiVD4Qc=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-QZuQkNb3ePeDeT7TaC3fIJT6AZ6KVD8XZyzZWQF2EYI=";
+          hash = "sha256-Ptf9VRvKxtqqeJ7OLl1wHg4g40lLOEcW+PWveB+BTYg=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-5DwiiW2GCsU1qBsc6ysBSLp3XXdVqkdi491/hNDvZ7o=";
+          hash = "sha256-TfmzMV0sYHL/TN6HDDIijFKVZDbecLFzXcJts3/7JLE=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.263";
+      version = "2.1.265";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
