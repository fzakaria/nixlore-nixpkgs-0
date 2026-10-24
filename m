From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] vimPlugins: resolve github repository redirects
Date: Sat, 24 Oct 2026 04:16:59 +0000
Message-ID: <578161.patch.4c16c76133e4@nixpkgs.nixlore.dev>
In-Reply-To: <578161@nixpkgs.nixlore.dev>
References: <578161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578161/commits/4c16c76133e417005f7f43c4e6e2fba073574980
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json  | 4 ++++
 pkgs/applications/editors/vim/plugins/generated.nix    | 8 ++++----
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 3 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index be90259ea1c5..69a1cb751e99 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -275,6 +275,10 @@
         "date": "2026-02-04",
         "new": "vim-ipython"
     },
+    "kanagawa-paper-nvim": {
+        "date": "2026-10-22",
+        "new": "kanagawa-paper"
+    },
     "latex-live-preview": {
         "date": "2026-02-04",
         "new": "vim-latex-live-preview"
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 889ad7e67db5..977af05aeafc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8489,16 +8489,16 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  kanagawa-paper-nvim = buildVimPlugin {
-    pname = "kanagawa-paper.nvim";
+  kanagawa-paper = buildVimPlugin {
+    pname = "kanagawa-paper";
     version = "4.1.0";
     src = fetchFromGitHub {
       owner = "thesimonho";
-      repo = "kanagawa-paper.nvim";
+      repo = "kanagawa-paper";
       tag = "v4.1.0";
       hash = "sha256-Xvbmnnpns/mkOgjeWHxf7yC8BPKNsdIS0U4+7LbIZf4=";
     };
-    meta.homepage = "https://github.com/thesimonho/kanagawa-paper.nvim/";
+    meta.homepage = "https://github.com/thesimonho/kanagawa-paper/";
     meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 7ade42295186..6b56ad4ca5ed 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -603,7 +603,7 @@ https://github.com/JuliaEditorSupport/julia-vim/,,
 https://github.com/kiyoon/jupynium.nvim/,,
 https://github.com/GCBallesteros/jupytext.nvim/,,
 https://github.com/nxuv/just.nvim/,,
-https://github.com/thesimonho/kanagawa-paper.nvim/,,
+https://github.com/thesimonho/kanagawa-paper/,,
 https://github.com/rebelot/kanagawa.nvim/,,
 https://github.com/webhooked/kanso.nvim/,,
 https://github.com/imsnif/kdl.vim/,,
