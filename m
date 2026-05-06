From: "ed209" <git@ed209.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.LazyVim: 15.15.0 -> 15.15.0-unstable-2026-04-26
Date: Wed, 06 May 2026 10:41:05 +0000
Message-ID: <517261.patch.8fa93cc53d98@nixpkgs.nixlore.dev>
In-Reply-To: <517261@nixpkgs.nixlore.dev>
References: <517261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517261/commits/8fa93cc53d9838faf59dba4b95b25d37bf65e1c4
X-GitHub-Login: wadeduvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix    | 6 +++---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 10c057d3f55f..6175c4315a25 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -222,12 +222,12 @@ final: prev: {
 
   LazyVim = buildVimPlugin {
     pname = "LazyVim";
-    version = "15.15.0";
+    version = "15.15.0-unstable-2026-04-26";
     src = fetchFromGitHub {
       owner = "LazyVim";
       repo = "LazyVim";
-      tag = "v15.15.0";
-      hash = "sha256-IANdrxjLdthOPjKuYqkWBDkbqwX0CxOO0heCFNnQFCA=";
+      rev = "7c1301b89563198d1b2a295e673f6a7205adc076";
+      hash = "sha256-SF0u7mGPxNgDXx/K36irU/I3FMCZjHlO52/NBp5gfTU=";
     };
     meta.homepage = "https://github.com/LazyVim/LazyVim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index be8e7bb244c1..3038463b1d4b 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -14,7 +14,7 @@ https://github.com/vim-scripts/Improved-AnsiEsc/,,
 https://github.com/ionide/Ionide-vim/,,
 https://github.com/martinda/Jenkinsfile-vim-syntax/,,
 https://github.com/vigoux/LanguageTool.nvim/,,
-https://github.com/LazyVim/LazyVim/,,
+https://github.com/LazyVim/LazyVim/,main,
 https://github.com/Yggdroot/LeaderF/,,
 https://github.com/goropikari/LibDeflate.nvim/,,
 https://github.com/molleweide/LuaSnip-snippets.nvim/,,
