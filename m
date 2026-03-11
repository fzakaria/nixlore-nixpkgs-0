From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins: resolve github repository redirects
Date: Wed, 11 Mar 2026 14:48:35 +0000
Message-ID: <498898.patch.7ca8101e38d4@nixpkgs.nixlore.dev>
In-Reply-To: <498898@nixpkgs.nixlore.dev>
References: <498898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498898/commits/7ca8101e38d40acf70b7714519f68e51cc795192
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/deprecated.json       | 304 +++++++++---------
 .../editors/vim/plugins/vim-plugin-names      |   4 +-
 2 files changed, 154 insertions(+), 154 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 85a81ee8814e..fa8c481f4917 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,4 +1,100 @@
 {
+    "BufOnly": {
+        "date": "2026-02-04",
+        "new": "BufOnly-vim"
+    },
+    "CSApprox": {
+        "date": "2026-02-04",
+        "new": "csapprox"
+    },
+    "Colour_Sampler_Pack": {
+        "date": "2026-02-04",
+        "new": "Colour-Sampler-Pack"
+    },
+    "Cosco": {
+        "date": "2026-02-04",
+        "new": "cosco-vim"
+    },
+    "Gist": {
+        "date": "2026-02-04",
+        "new": "vim-gist"
+    },
+    "Gundo": {
+        "date": "2026-02-04",
+        "new": "gundo-vim"
+    },
+    "Hoogle": {
+        "date": "2026-02-04",
+        "new": "vim-hoogle"
+    },
+    "Solarized": {
+        "date": "2026-02-04",
+        "new": "vim-colors-solarized"
+    },
+    "Supertab": {
+        "date": "2026-02-04",
+        "new": "supertab"
+    },
+    "Syntastic": {
+        "date": "2026-02-04",
+        "new": "syntastic"
+    },
+    "SyntaxRange": {
+        "date": "2026-02-04",
+        "new": "vim-SyntaxRange"
+    },
+    "Tabular": {
+        "date": "2026-02-04",
+        "new": "tabular"
+    },
+    "Tagbar": {
+        "date": "2026-02-04",
+        "new": "tagbar"
+    },
+    "The_NERD_Commenter": {
+        "date": "2026-02-04",
+        "new": "nerdcommenter"
+    },
+    "The_NERD_tree": {
+        "date": "2026-02-04",
+        "new": "nerdtree"
+    },
+    "UltiSnips": {
+        "date": "2026-02-04",
+        "new": "ultisnips"
+    },
+    "WebAPI": {
+        "date": "2026-02-04",
+        "new": "webapi-vim"
+    },
+    "Yankring": {
+        "date": "2026-02-04",
+        "new": "YankRing-vim"
+    },
+    "airline": {
+        "date": "2026-02-04",
+        "new": "vim-airline"
+    },
+    "alternative": {
+        "date": "2026-02-04",
+        "new": "a-vim"
+    },
+    "bats": {
+        "date": "2026-02-04",
+        "new": "bats-vim"
+    },
+    "calendar": {
+        "date": "2026-02-04",
+        "new": "calendar-vim"
+    },
+    "caw": {
+        "date": "2026-02-04",
+        "new": "caw-vim"
+    },
+    "chad": {
+        "date": "2026-02-04",
+        "new": "chadtree"
+    },
     "codeium-nvim": {
         "date": "2025-04-09",
         "new": "windsurf-nvim"
@@ -187,6 +283,34 @@
         "date": "2024-10-28",
         "new": "magma-nvim"
     },
+    "maktaba": {
+        "date": "2026-02-04",
+        "new": "vim-maktaba"
+    },
+    "multiple-cursors": {
+        "date": "2026-02-04",
+        "new": "vim-multiple-cursors"
+    },
+    "necoGhc": {
+        "date": "2026-02-04",
+        "new": "neco-ghc"
+    },
+    "neocomplete": {
+        "date": "2026-02-04",
+        "new": "neocomplete-vim"
+    },
+    "neoinclude": {
+        "date": "2026-02-04",
+        "new": "neoinclude-vim"
+    },
+    "neomru": {
+        "date": "2026-02-04",
+        "new": "neomru-vim"
+    },
+    "neosnippet": {
+        "date": "2026-02-04",
+        "new": "neosnippet-vim"
+    },
     "nvim-base16": {
         "date": "2024-02-15",
         "new": "base16-nvim"
@@ -195,6 +319,30 @@
         "date": "2024-11-19",
         "new": "nvim-cmp"
     },
+    "open-browser": {
+        "date": "2026-02-04",
+        "new": "open-browser-vim"
+    },
+    "pathogen": {
+        "date": "2026-02-04",
+        "new": "vim-pathogen"
+    },
+    "polyglot": {
+        "date": "2026-02-04",
+        "new": "vim-polyglot"
+    },
+    "prettyprint": {
+        "date": "2026-02-04",
+        "new": "vim-prettyprint"
+    },
+    "quickrun": {
+        "date": "2026-02-04",
+        "new": "vim-quickrun"
+    },
+    "rainbow_parentheses": {
+        "date": "2026-02-04",
+        "new": "rainbow_parentheses-vim"
+    },
     "render-markdown": {
         "date": "2024-09-16",
         "new": "render-markdown-nvim"
@@ -315,158 +463,6 @@
         "date": "2024-03-16",
         "new": "zarchive-vim-fsharp"
     },
-    "vscode-diff-nvim": {
-        "date": "2026-01-10",
-        "new": "codediff-nvim"
-    },
-    "BufOnly": {
-        "date": "2026-02-04",
-        "new": "BufOnly-vim"
-    },
-    "CSApprox": {
-        "date": "2026-02-04",
-        "new": "csapprox"
-    },
-    "Colour_Sampler_Pack": {
-        "date": "2026-02-04",
-        "new": "Colour-Sampler-Pack"
-    },
-    "Cosco": {
-        "date": "2026-02-04",
-        "new": "cosco-vim"
-    },
-    "Gist": {
-        "date": "2026-02-04",
-        "new": "vim-gist"
-    },
-    "Gundo": {
-        "date": "2026-02-04",
-        "new": "gundo-vim"
-    },
-    "Hoogle": {
-        "date": "2026-02-04",
-        "new": "vim-hoogle"
-    },
-    "Solarized": {
-        "date": "2026-02-04",
-        "new": "vim-colors-solarized"
-    },
-    "Supertab": {
-        "date": "2026-02-04",
-        "new": "supertab"
-    },
-    "Syntastic": {
-        "date": "2026-02-04",
-        "new": "syntastic"
-    },
-    "SyntaxRange": {
-        "date": "2026-02-04",
-        "new": "vim-SyntaxRange"
-    },
-    "Tabular": {
-        "date": "2026-02-04",
-        "new": "tabular"
-    },
-    "Tagbar": {
-        "date": "2026-02-04",
-        "new": "tagbar"
-    },
-    "The_NERD_Commenter": {
-        "date": "2026-02-04",
-        "new": "nerdcommenter"
-    },
-    "The_NERD_tree": {
-        "date": "2026-02-04",
-        "new": "nerdtree"
-    },
-    "UltiSnips": {
-        "date": "2026-02-04",
-        "new": "ultisnips"
-    },
-    "WebAPI": {
-        "date": "2026-02-04",
-        "new": "webapi-vim"
-    },
-    "Yankring": {
-        "date": "2026-02-04",
-        "new": "YankRing-vim"
-    },
-    "airline": {
-        "date": "2026-02-04",
-        "new": "vim-airline"
-    },
-    "alternative": {
-        "date": "2026-02-04",
-        "new": "a-vim"
-    },
-    "bats": {
-        "date": "2026-02-04",
-        "new": "bats-vim"
-    },
-    "calendar": {
-        "date": "2026-02-04",
-        "new": "calendar-vim"
-    },
-    "caw": {
-        "date": "2026-02-04",
-        "new": "caw-vim"
-    },
-    "chad": {
-        "date": "2026-02-04",
-        "new": "chadtree"
-    },
-    "maktaba": {
-        "date": "2026-02-04",
-        "new": "vim-maktaba"
-    },
-    "multiple-cursors": {
-        "date": "2026-02-04",
-        "new": "vim-multiple-cursors"
-    },
-    "necoGhc": {
-        "date": "2026-02-04",
-        "new": "neco-ghc"
-    },
-    "neocomplete": {
-        "date": "2026-02-04",
-        "new": "neocomplete-vim"
-    },
-    "neoinclude": {
-        "date": "2026-02-04",
-        "new": "neoinclude-vim"
-    },
-    "neomru": {
-        "date": "2026-02-04",
-        "new": "neomru-vim"
-    },
-    "neosnippet": {
-        "date": "2026-02-04",
-        "new": "neosnippet-vim"
-    },
-    "open-browser": {
-        "date": "2026-02-04",
-        "new": "open-browser-vim"
-    },
-    "pathogen": {
-        "date": "2026-02-04",
-        "new": "vim-pathogen"
-    },
-    "polyglot": {
-        "date": "2026-02-04",
-        "new": "vim-polyglot"
-    },
-    "prettyprint": {
-        "date": "2026-02-04",
-        "new": "vim-prettyprint"
-    },
-    "quickrun": {
-        "date": "2026-02-04",
-        "new": "vim-quickrun"
-    },
-    "rainbow_parentheses": {
-        "date": "2026-02-04",
-        "new": "rainbow_parentheses-vim"
-    },
     "vimproc": {
         "date": "2026-02-04",
         "new": "vimproc-vim"
@@ -479,6 +475,10 @@
         "date": "2026-02-04",
         "new": "vim-vinegar"
     },
+    "vscode-diff-nvim": {
+        "date": "2026-01-10",
+        "new": "codediff-nvim"
+    },
     "watchdogs": {
         "date": "2026-02-04",
         "new": "vim-watchdogs"
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ebfc5d978792..ba60489bb95f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -57,7 +57,7 @@ https://github.com/derekelkins/agda-vim/,,
 https://github.com/emmanueltouzery/agitator.nvim/,HEAD,
 https://github.com/aduros/ai.vim/,HEAD,
 https://github.com/joshuavial/aider.nvim/,HEAD,
-https://github.com/p00f/alabaster.nvim/,HEAD,
+https://github.com/dchinmay2/alabaster.nvim/,HEAD,
 https://github.com/slashmili/alchemist.vim/,,
 https://github.com/dense-analysis/ale/,,
 https://github.com/vim-scripts/align/,,
@@ -461,7 +461,7 @@ https://github.com/gregsexton/gitv/,,
 https://github.com/DNLHC/glance.nvim/,HEAD,
 https://github.com/ellisonleao/glow.nvim/,,
 https://github.com/ray-x/go.nvim/,HEAD,
-https://github.com/p00f/godbolt.nvim/,HEAD,
+https://github.com/dchinmay2/godbolt.nvim/,HEAD,
 https://github.com/roman/golden-ratio/,,
 https://github.com/buoto/gotests-vim/,,
 https://github.com/rmagatti/goto-preview/,,
