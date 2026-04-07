From: "Tomas Rivera" <137088692+Totorile1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins.runner-nvim: init at 0-unstable-2026-02-11
Date: Tue, 07 Apr 2026 10:30:41 +0000
Message-ID: <507562.patch.bc3ec9e1d99d@nixpkgs.nixlore.dev>
In-Reply-To: <507562@nixpkgs.nixlore.dev>
References: <507562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507562/commits/bc3ec9e1d99d6a8f8c23adc4b89ac5a2281ca3b9
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TheLazyCat00/runner-nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  3 ++-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 878ffb2064d6..e935b8fd770f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14139,6 +14139,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  runner-nvim = buildVimPlugin {
+    pname = "runner-nvim";
+    version = "0-unstable-2026-02-11";
+    src = fetchFromGitHub {
+      owner = "TheLazyCat00";
+      repo = "runner-nvim";
+      rev = "fff7bc209c0c1effa17c326eed3a2a64939ee009";
+      hash = "sha256-EqWwQ/8BAC7RdS0mowxOtcJoGFu7YD/XrKSAbjQtHTg=";
+    };
+    meta.homepage = "https://github.com/TheLazyCat00/runner-nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   rust-tools-nvim = buildVimPlugin {
     pname = "rust-tools.nvim";
     version = "0-unstable-2024-01-03";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index a8135333b62e..80cdd6b3bd66 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -843,9 +843,9 @@ https://github.com/nacro90/numb.nvim/,,
 https://github.com/nvchad/nvchad/,HEAD,
 https://github.com/nvchad/ui/,HEAD,nvchad-ui
 https://github.com/ChristianChiarulli/nvcode-color-schemes.vim/,,
-https://github.com/mfussenegger/nvim-ansible/,HEAD,
 https://github.com/AckslD/nvim-FeMaco.lua/,HEAD,
 https://github.com/nathanmsmith/nvim-ale-diagnostic/,,
+https://github.com/mfussenegger/nvim-ansible/,HEAD,
 https://github.com/windwp/nvim-autopairs/,,
 https://github.com/Canop/nvim-bacon/,HEAD,
 https://github.com/code-biscuits/nvim-biscuits/,HEAD,
@@ -1086,6 +1086,7 @@ https://github.com/rose-pine/neovim/,main,rose-pine
 https://github.com/seblyng/roslyn.nvim/,HEAD,
 https://github.com/keith/rspec.vim/,,
 https://github.com/ccarpita/rtorrent-syntax-file/,,
+https://github.com/TheLazyCat00/runner-nvim/,HEAD,
 https://github.com/simrat39/rust-tools.nvim/,,
 https://github.com/rust-lang/rust.vim/,,
 https://github.com/tris203/rzls.nvim/,HEAD,
