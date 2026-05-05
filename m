From: "Jack77793" <jack77793@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nordic-nvim: 0-unstable-2024-06-16 -> 0.2.0
Date: Tue, 05 May 2026 15:46:01 +0000
Message-ID: <516919.patch.c0419bde3817@nixpkgs.nixlore.dev>
In-Reply-To: <516919@nixpkgs.nixlore.dev>
References: <516919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516919/commits/c0419bde3817905dfdb07f36c7348a9992d9c813
X-GitHub-Login: Jack77793
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++------
 .../editors/vim/plugins/vim-plugin-names             |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b19049f2e798..10c057d3f55f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11948,14 +11948,14 @@ final: prev: {
 
   nordic-nvim = buildVimPlugin {
     pname = "nordic.nvim";
-    version = "0-unstable-2024-06-16";
+    version = "0.2.0";
     src = fetchFromGitHub {
-      owner = "andersevenrud";
+      owner = "alexvzyl";
       repo = "nordic.nvim";
-      rev = "c88388b2a5f6e621df2718c316b856d4971bb89d";
-      hash = "sha256-ipmt0xD2zTfoh8fyYG4+09uVL2ef98FE9VwWpWJtQks=";
+      tag = "0.2.0";
+      hash = "sha256-kjr4SsRbKfVgNjAFWybkRQ8/QDOPLm7lbysi6Gblpfg=";
     };
-    meta.homepage = "https://github.com/andersevenrud/nordic.nvim/";
+    meta.homepage = "https://github.com/alexvzyl/nordic.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
@@ -25838,7 +25838,7 @@ final: prev: {
       hash = "sha256-I+nPSItC/0M8QTs1mVX7F+KjtezYpq9GFpUdsFl6bTE=";
     };
     meta.homepage = "https://codeberg.org/ziglang/zig.vim/";
-    meta.license = lib.licenses.unfree;
+    meta.license = unfree;
     meta.hydraPlatforms = [ ];
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 33926878370a..be8e7bb244c1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -851,7 +851,7 @@ https://github.com/folke/noice.nvim/,,
 https://github.com/nvimtools/none-ls.nvim/,,
 https://github.com/nordtheme/vim/,,nord-vim
 https://github.com/shaunsingh/nord.nvim/,,
-https://github.com/andersevenrud/nordic.nvim/,,
+https://github.com/alexvzyl/nordic.nvim/,,
 https://github.com/vigoux/notifier.nvim/,,
 https://github.com/jlesquembre/nterm.nvim/,,
 https://github.com/jose-elias-alvarez/null-ls.nvim/,,
