From: "Frede Braendstrup" <frederikbraendstrup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vscode-diff-nvim: init at 2025-11-29
Date: Sat, 29 Nov 2025 20:36:44 +0000
Message-ID: <466365.patch.760127b22773@nixpkgs.nixlore.dev>
In-Reply-To: <466365@nixpkgs.nixlore.dev>
References: <466365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466365/commits/760127b22773565b262a7b9b8783d86c3275a5eb
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix    | 6 +++---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 3e7f240f9b6b..36ef4e0ed096 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -22314,12 +22314,12 @@ final: prev: {
 
   vscode-diff-nvim = buildVimPlugin {
     pname = "vscode-diff.nvim";
-    version = "2025-11-26";
+    version = "2025-11-29";
     src = fetchFromGitHub {
       owner = "esmuellert";
       repo = "vscode-diff.nvim";
-      rev = "94bba113413cb660397f219d4096775338ea08e1";
-      sha256 = "17kll9vclgy7flvxbw4hc2fj4xnn1hq3ds3s9fg0z7x9nmf23v85";
+      rev = "1cde497f876e1d959b1d008aca70f48bf9848513";
+      sha256 = "12l3ar0igqbn6l73by3dcbl4f1k5dgbac8xc1mii3anfmhaxnvqh";
     };
     meta.homepage = "https://github.com/esmuellert/vscode-diff.nvim/";
     meta.hydraPlatforms = [ ];
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index bd92c7adb3ad..3212999ef822 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1714,6 +1714,7 @@ https://github.com/liuchengxu/vista.vim/,,
 https://github.com/mcauley-penney/visual-whitespace.nvim/,HEAD,
 https://github.com/EthanJWright/vs-tasks.nvim/,HEAD,
 https://github.com/esmuellert/vscode-diff.nvim/,HEAD,
+https://github.com/esmuellert/vscode-diff.nvim/,HEAD,
 https://github.com/Mofiqul/vscode.nvim/,,
 https://github.com/dylanaraps/wal.vim/,,
 https://github.com/mattn/webapi-vim/,,
