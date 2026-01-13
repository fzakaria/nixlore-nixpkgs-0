From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] vimPlugins: remove duplicate vscode-diff definition
Date: Tue, 13 Jan 2026 14:52:15 +0000
Message-ID: <479709.patch.9656e6dc48de@nixpkgs.nixlore.dev>
In-Reply-To: <479709@nixpkgs.nixlore.dev>
References: <479709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479709/commits/9656e6dc48de59da8166b36ef502a845ca75f192
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to non-generated in https://github.com/NixOS/nixpkgs/pull/467493

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 -------------
 .../editors/vim/plugins/vim-plugin-names            |  1 -
 2 files changed, 14 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 019d530e0096..a3fa360b46b1 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -22598,19 +22598,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  vscode-diff-nvim = buildVimPlugin {
-    pname = "vscode-diff.nvim";
-    version = "2.8.0-unstable-2026-01-10";
-    src = fetchFromGitHub {
-      owner = "esmuellert";
-      repo = "codediff.nvim";
-      rev = "5c52cdd4d007e72062cb0fd2fb398197b6d51040";
-      hash = "sha256-pGDjzwjz3OOpMOAJGR5oHAv/LBlUlbMbYGenvB8SNiU=";
-    };
-    meta.homepage = "https://github.com/esmuellert/codediff.nvim/";
-    meta.hydraPlatforms = [ ];
-  };
-
   vscode-nvim = buildVimPlugin {
     pname = "vscode.nvim";
     version = "0-unstable-2025-12-03";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index d2e8b21a98f3..5f769dfd235c 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -246,7 +246,6 @@ https://github.com/ravitemer/codecompanion-history.nvim/,HEAD,
 https://github.com/franco-ruggeri/codecompanion-lualine.nvim/,HEAD,
 https://github.com/franco-ruggeri/codecompanion-spinner.nvim/,HEAD,
 https://github.com/olimorris/codecompanion.nvim/,HEAD,
-https://github.com/esmuellert/codediff.nvim/,HEAD,
 https://github.com/mrjones2014/codesettings.nvim/,HEAD,
 https://github.com/gorbit99/codewindow.nvim/,HEAD,
 https://github.com/metakirby5/codi.vim/,,
