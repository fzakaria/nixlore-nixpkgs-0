From: "Tomas Rivera" <137088692+Totorile1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vivify-vim: init at 0-unstable-2025-08-08
Date: Tue, 31 Mar 2026 09:11:12 +0000
Message-ID: <505240.patch.db3fbe32f27e@nixpkgs.nixlore.dev>
In-Reply-To: <505240@nixpkgs.nixlore.dev>
References: <505240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505240/commits/db3fbe32f27e81f782ce1edee1515a25b8957625
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jannis-baum/vivify.vim
---
 .../editors/vim/plugins/generated.nix         | 39 ++++++++++++-------
 .../editors/vim/plugins/vim-plugin-names      |  3 +-
 2 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e01bbea8acf5..e56854ec3aa8 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -22902,6 +22902,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vivify-vim = buildVimPlugin {
+    pname = "vivify.vim";
+    version = "0-unstable-2025-08-08";
+    src = fetchFromGitHub {
+      owner = "jannis-baum";
+      repo = "vivify.vim";
+      rev = "99a1539a440633ee7a164e094a736c04acc2335d";
+      hash = "sha256-tF77R2WHSc+YXltWkntNFC8mouaEYn640PqCfis0zW0=";
+    };
+    meta.homepage = "https://github.com/jannis-baum/vivify.vim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   vs-tasks-nvim = buildVimPlugin {
     pname = "vs-tasks.nvim";
     version = "0-unstable-2025-10-27";
@@ -23344,19 +23357,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  yanky-nvim = buildVimPlugin {
-    pname = "yanky.nvim";
-    version = "2.0.0-unstable-2026-03-12";
-    src = fetchFromGitHub {
-      owner = "gbprod";
-      repo = "yanky.nvim";
-      rev = "784188e0a7363e762e53140f39124d786aec0832";
-      hash = "sha256-oGiXbSXo48NbaImzIKquEvplPCotLeIs4scvbhO6wyA=";
-    };
-    meta.homepage = "https://github.com/gbprod/yanky.nvim/";
-    meta.hydraPlatforms = [ ];
-  };
-
   yank-path-nvim = buildVimPlugin {
     pname = "yank-path.nvim";
     version = "0-unstable-2025-12-11";
@@ -23370,6 +23370,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  yanky-nvim = buildVimPlugin {
+    pname = "yanky.nvim";
+    version = "2.0.0-unstable-2026-03-12";
+    src = fetchFromGitHub {
+      owner = "gbprod";
+      repo = "yanky.nvim";
+      rev = "784188e0a7363e762e53140f39124d786aec0832";
+      hash = "sha256-oGiXbSXo48NbaImzIKquEvplPCotLeIs4scvbhO6wyA=";
+    };
+    meta.homepage = "https://github.com/gbprod/yanky.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   yats-vim = buildVimPlugin {
     pname = "yats.vim";
     version = "0-unstable-2025-12-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 15da18f94e6d..263991c981a8 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1759,6 +1759,7 @@ https://github.com/vim-scripts/vis/,,
 https://github.com/navicore/vissort.vim/,,
 https://github.com/liuchengxu/vista.vim/,,
 https://github.com/mcauley-penney/visual-whitespace.nvim/,HEAD,
+https://github.com/jannis-baum/vivify.vim/,HEAD,
 https://github.com/EthanJWright/vs-tasks.nvim/,HEAD,
 https://github.com/Mofiqul/vscode.nvim/,,
 https://github.com/dylanaraps/wal.vim/,,
@@ -1793,8 +1794,8 @@ https://github.com/guns/xterm-color-table.vim/,,
 https://github.com/y9san9/y9nika.nvim/,HEAD,
 https://github.com/someone-stole-my-name/yaml-companion.nvim/,HEAD,
 https://github.com/cwrau/yaml-schema-detect.nvim/,HEAD,
-https://github.com/gbprod/yanky.nvim/,HEAD,
 https://github.com/ywpkwon/yank-path.nvim/,HEAD,
+https://github.com/gbprod/yanky.nvim/,HEAD,
 https://github.com/HerringtonDarkholme/yats.vim/,,
 https://github.com/mikavilpas/yazi.nvim/,HEAD,
 https://github.com/lucasew/yescapsquit.vim/,HEAD,
