From: "Shin Morisawa" <git@tryh4rd.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.tokyodark-nvim: init at 0-unstable-2025-11-13
Date: Sun, 12 Apr 2026 04:38:29 +0000
Message-ID: <509173.patch.f68a32b05f8d@nixpkgs.nixlore.dev>
In-Reply-To: <509173@nixpkgs.nixlore.dev>
References: <509173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509173/commits/f68a32b05f8dd69c48f4dc9a8603dc14843ba3e9
X-GitHub-Login: tryh4rd3rr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tiagovla/tokyodark.nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f474648acdb5..87ac3ebe270d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16426,6 +16426,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  tokyodark-nvim = buildVimPlugin {
+    pname = "tokyodark.nvim";
+    version = "0-unstable-2025-11-13";
+    src = fetchFromGitHub {
+      owner = "tiagovla";
+      repo = "tokyodark.nvim";
+      rev = "659aff3c73dc2e0159314050a81671f0b2eaad01";
+      hash = "sha256-THvvevUwK3p/aZW+FI2RNnduqWBcmWF5tueYwEY43FI=";
+    };
+    meta.homepage = "https://github.com/tiagovla/tokyodark.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   tokyonight-nvim = buildVimPlugin {
     pname = "tokyonight.nvim";
     version = "4.14.1-unstable-2026-03-24";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 5098d8cf10f8..132b9818d97e 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1262,6 +1262,7 @@ https://github.com/edkolev/tmuxline.vim/,,
 https://github.com/folke/todo-comments.nvim/,,
 https://github.com/freitass/todo.txt-vim/,,
 https://github.com/akinsho/toggleterm.nvim/,,
+https://github.com/tiagovla/tokyodark.nvim/,HEAD,
 https://github.com/folke/tokyonight.nvim/,,
 https://github.com/markonm/traces.vim/,,
 https://github.com/LeonHeidelbach/trailblazer.nvim/,HEAD,
