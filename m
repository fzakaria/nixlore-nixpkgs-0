From: "mmfallacy" <mmfallacy@vesperon>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.codecompanion-spinner-nvim: init at 2025-09-11
Date: Fri, 03 Oct 2025 16:12:58 +0000
Message-ID: <448276.patch.7ae7be9af1d4@nixpkgs.nixlore.dev>
In-Reply-To: <448276@nixpkgs.nixlore.dev>
References: <448276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448276/commits/7ae7be9af1d40c2d9d55cb4f186ad2d9fd40ff13
X-GitHub-Login: mmfallacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4e49ca749698..66d1b08b4b25 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3078,6 +3078,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  codecompanion-spinner-nvim = buildVimPlugin {
+    pname = "codecompanion-spinner.nvim";
+    version = "2025-09-11";
+    src = fetchFromGitHub {
+      owner = "franco-ruggeri";
+      repo = "codecompanion-spinner.nvim";
+      rev = "c1fa2a84ea1aed687aaed60df65e347c280f4f22";
+      sha256 = "05cyf6wnzfj7jdyd2ppfs2r5i3mld2h4lwsfjm5qkn9lc70samps";
+    };
+    meta.homepage = "https://github.com/franco-ruggeri/codecompanion-spinner.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   codewindow-nvim = buildVimPlugin {
     pname = "codewindow.nvim";
     version = "2025-05-22";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index dd6b06a284ed..4f4b8c7d5fdb 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -234,6 +234,7 @@ https://github.com/neoclide/coc.nvim/,release,
 https://github.com/manicmaniac/coconut.vim/,HEAD,
 https://github.com/ravitemer/codecompanion-history.nvim/,HEAD,
 https://github.com/franco-ruggeri/codecompanion-lualine.nvim/,HEAD,
+https://github.com/franco-ruggeri/codecompanion-spinner.nvim/,HEAD,
 https://github.com/olimorris/codecompanion.nvim/,HEAD,
 https://github.com/gorbit99/codewindow.nvim/,HEAD,
 https://github.com/metakirby5/codi.vim/,,
