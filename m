From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins: remove old deprecations
Date: Wed, 04 Feb 2026 16:48:44 +0000
Message-ID: <486970.patch.8eefb3ab1032@nixpkgs.nixlore.dev>
In-Reply-To: <486970@nixpkgs.nixlore.dev>
References: <486970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486970/commits/8eefb3ab1032790c6b6b4cdfaa095cc9f1f9ec12
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping deprecations that are multiple releases old. User's have had
plenty of warning.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/deprecated.json       | 58 +------------------
 1 file changed, 1 insertion(+), 57 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 5677af1a1084..6f053e1ca96b 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,8 +1,4 @@
 {
-    "TrueZen-nvim": {
-        "date": "2022-07-27",
-        "new": "true-zen-nvim"
-    },
     "codeium-nvim": {
         "date": "2025-04-09",
         "new": "windsurf-nvim"
@@ -23,10 +19,6 @@
         "date": "2024-11-19",
         "new": "cmp-tabnine"
     },
-    "compe-tmux": {
-        "date": "2021-12-07",
-        "new": "cmp-tmux"
-    },
     "compe-zsh": {
         "date": "2024-11-19",
         "new": "cmp-zsh"
@@ -39,88 +31,40 @@
         "date": "2024-05-12",
         "new": "vim-gina"
     },
-    "gist-vim": {
-        "date": "2020-03-27",
-        "new": "vim-gist"
-    },
-    "lspsaga-nvim-original": {
-        "date": "2023-08-08",
-        "new": "lspsaga-nvim"
-    },
     "lua-async-await": {
         "date": "2025-01-09",
         "new": "lua-async"
     },
-    "lua-dev-nvim": {
-        "date": "2022-10-14",
-        "new": "neodev-nvim"
-    },
     "magma-nvim-goose": {
         "date": "2024-10-28",
         "new": "magma-nvim"
     },
-    "nvchad-extensions": {
-        "date": "2023-08-19",
-        "new": "nvchad-ui"
-    },
     "nvim-base16": {
         "date": "2024-02-15",
         "new": "base16-nvim"
     },
-    "nvim-bufferline-lua": {
-        "date": "2021-08-22",
-        "new": "bufferline-nvim"
-    },
     "nvim-compe": {
         "date": "2024-11-19",
         "new": "nvim-cmp"
     },
-    "nvim-lsp": {
-        "date": "2020-08-31",
-        "new": "nvim-lspconfig"
-    },
-    "nvim-toggleterm-lua": {
-        "date": "2021-08-22",
-        "new": "toggleterm-nvim"
-    },
-    "orgmode-nvim": {
-        "date": "2021-11-28",
-        "new": "orgmode"
-    },
     "render-markdown": {
         "date": "2024-09-16",
         "new": "render-markdown-nvim"
     },
-    "sql-nvim": {
-        "date": "2021-09-03",
-        "new": "sqlite-lua"
-    },
     "suda-vim": {
         "date": "2024-05-12",
         "new": "vim-suda"
     },
     "taskwarrior": {
         "date": "2024-08-13",
-        "new": "taskwarrior3 or taskwarrior2"
+        "new": "taskwarrior2"
     },
     "vim-fsharp": {
         "date": "2024-03-16",
         "new": "zarchive-vim-fsharp"
     },
-    "vim-jade": {
-        "date": "2020-03-27",
-        "new": "vim-pug"
-    },
     "vscode-diff-nvim": {
         "date": "2026-01-10",
         "new": "codediff-nvim"
-    },
-    "vundle": {
-        "date": "2020-03-27",
-        "new": "Vundle-vim"
-    },
-    "youcompleteme": {
-        "date": "2020-03-27",
-        "new": "YouCompleteMe"
     }
 }
