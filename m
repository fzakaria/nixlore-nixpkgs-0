From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.anthropic.claude-code: 2.1.314 -> 2.1.317
Date: Tue, 03 Nov 2026 04:58:25 +0000
Message-ID: <582548.patch.5377665174e2@nixpkgs.nixlore.dev>
In-Reply-To: <582548@nixpkgs.nixlore.dev>
References: <582548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582548/commits/5377665174e2a6441e877290b8db7f22c5264f91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/anthropic.claude-code/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 1cb332976324..fbb7d59bea8c 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-vZfzIOXqmxrkNuKnicXBITaVBV59S2UbGrf3unrFXUE=";
+          hash = "sha256-aIrOAQ/XiemoHBpWrq6J4SLzaJAd1nNEULsoKCNmRQs=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-RK/STFGNhLata3aQWrEXqLG85gx8D3oojCZtDmfKM/U=";
+          hash = "sha256-AvZNtVY6YLKehtVJEeu4TO2Ds9G7ZkcqyY7iQBUF7ng=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-wQF+wDOeYLPrdixEl9ZEip0LPW0Muwn4YmS8IZ5z5vQ=";
+          hash = "sha256-C/6ynOZAzvmIgRzrHgy9g+M3JUM9OzwD/SZYYBZTXfQ=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.314";
+      version = "2.1.317";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
