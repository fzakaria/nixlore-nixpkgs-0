From: "sia" <sia@nixos>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins.toggable-term-nvim: init at 0-unstable-2026-10-04
Date: Sun, 04 Oct 2026 04:11:36 +0000
Message-ID: <570050.patch.25435917ecbf@nixpkgs.nixlore.dev>
In-Reply-To: <570050@nixpkgs.nixlore.dev>
References: <570050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570050/commits/25435917ecbf3a835f920256e70ac8f50ca0647d
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sergioia-dev/toggable-term-nvim

Assisted-by: Pi 0.86.1 (deepseek-flash)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ff5479391377..f96ce7b19b8a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18402,6 +18402,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  toggable-term-nvim = buildVimPlugin {
+    pname = "toggable-term-nvim";
+    version = "0-unstable-2026-10-04";
+    src = fetchFromGitHub {
+      owner = "sergioia-dev";
+      repo = "toggable-term-nvim";
+      rev = "c61ddbcad7484b1306d643bd2a41699fbf0239d6";
+      hash = "sha256-ellFepBoskQ6iIV5lU7OSSyD7StOHsUgQFRoG+wbNDE=";
+    };
+    meta.homepage = "https://github.com/sergioia-dev/toggable-term-nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   toggleterm-nvim = buildVimPlugin {
     pname = "toggleterm.nvim";
     version = "2.13.1-unstable-2025-03-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index a6e2b9e093b9..2e756d412a75 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1312,6 +1312,7 @@ https://github.com/aserowy/tmux.nvim/,,
 https://github.com/edkolev/tmuxline.vim/,,
 https://github.com/folke/todo-comments.nvim/,,
 https://github.com/freitass/todo.txt-vim/,,
+https://github.com/sergioia-dev/toggable-term-nvim/,,
 https://github.com/akinsho/toggleterm.nvim/,,
 https://github.com/tiagovla/tokyodark.nvim/,,
 https://github.com/folke/tokyonight.nvim/,,
