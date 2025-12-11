From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vscode-diff-nvim: 1.6.2 -> 2.0.0-next.17
Date: Thu, 11 Dec 2025 10:53:38 +0000
Message-ID: <469866.patch.8dadd1318ee9@nixpkgs.nixlore.dev>
In-Reply-To: <469866@nixpkgs.nixlore.dev>
References: <469866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469866/commits/8dadd1318ee9c166d2f4056a7c932cb0dc986c94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vscode-diff-nvim/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix
index 0cfedc682a49..555679ddcb3e 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix
@@ -8,13 +8,13 @@
 }:
 vimUtils.buildVimPlugin rec {
   pname = "vscode-diff.nvim";
-  version = "1.6.2";
+  version = "2.0.0-next.17";
 
   src = fetchFromGitHub {
     owner = "esmuellert";
     repo = "vscode-diff.nvim";
     tag = "v${version}";
-    hash = "sha256-FyfVmxX40hAk1ch1PWtNi3FszAKfDk7XKEpnZfBw4I4=";
+    hash = "sha256-s0EDRKX7TmhKjznlc/fjSpce3HIWtl2Hh6xoR4qMdSE=";
   };
 
   dependencies = [ vimPlugins.nui-nvim ];
