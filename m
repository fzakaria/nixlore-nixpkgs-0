From: =?utf-8?q?Rapha=C3=ABl_Weis?= <raphael.weis.g@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.diffs-nvim: init at 0.3.0-unstable-2026-03-05
Date: Thu, 05 Mar 2026 10:40:34 +0000
Message-ID: <496846.patch.730cb058d5ec@nixpkgs.nixlore.dev>
In-Reply-To: <496846@nixpkgs.nixlore.dev>
References: <496846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496846/commits/730cb058d5eceb9deba8e44a831cfec4d6137a64
X-GitHub-Login: raphaelweis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/barrettruth/diffs.nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 83a5c9873f4e..aea54c3e4205 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4666,6 +4666,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  diffs-nvim = buildVimPlugin {
+    pname = "diffs.nvim";
+    version = "0.3.0-unstable-2026-03-05";
+    src = fetchFromGitHub {
+      owner = "barrettruth";
+      repo = "diffs.nvim";
+      rev = "7a3c4ea01e2ad53c6b54136bc19b7f0ad977da7d";
+      hash = "sha256-rsgboDQ7s9pIc+pDOJgwTA6c950CDY7gLsyn5oycsGI=";
+    };
+    meta.homepage = "https://github.com/barrettruth/diffs.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   diffview-nvim = buildVimPlugin {
     pname = "diffview.nvim";
     version = "0-unstable-2024-06-13";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 13c7055fd023..ebfc5d978792 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -357,6 +357,7 @@ https://github.com/onsails/diaglist.nvim/,,
 https://github.com/nvim-lua/diagnostic-nvim/,,
 https://github.com/3rd/diagram.nvim/,HEAD,
 https://github.com/monaqa/dial.nvim/,HEAD,
+https://github.com/barrettruth/diffs.nvim/,HEAD,
 https://github.com/sindrets/diffview.nvim/,,
 https://github.com/elihunter173/dirbuf.nvim/,HEAD,
 https://github.com/direnv/direnv.vim/,,
