From: "Heitor Augusto" <heitor@axolotl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gdscript-extended-lsp-nvim: init at 2025-10-28
Date: Mon, 10 Nov 2025 19:09:02 +0000
Message-ID: <460433.patch.79d36bb6a121@nixpkgs.nixlore.dev>
In-Reply-To: <460433@nixpkgs.nixlore.dev>
References: <460433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460433/commits/79d36bb6a121bf95c01c5e6f70a01d14e4a6bf90
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 08942cb6cd7b..6c4423fe7f6e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5633,6 +5633,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  gdscript-extended-lsp-nvim = buildVimPlugin {
+    pname = "gdscript-extended-lsp.nvim";
+    version = "2025-10-28";
+    src = fetchFromGitHub {
+      owner = "Teatek";
+      repo = "gdscript-extended-lsp.nvim";
+      rev = "27eab5f4979b759368a7760d6955fb93f147e97e";
+      sha256 = "1jilxsz49w720ai41zksvap6bsib347bz9xh0x8b0izcpmsdjc80";
+    };
+    meta.homepage = "https://github.com/Teatek/gdscript-extended-lsp.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   gen-nvim = buildVimPlugin {
     pname = "gen.nvim";
     version = "2025-05-03";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 6208e68e00ae..99eb15e46ec3 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -431,6 +431,7 @@ https://github.com/gfanto/fzf-lsp.nvim/,,
 https://github.com/junegunn/fzf.vim/,,
 https://github.com/NTBBloodbath/galaxyline.nvim/,,
 https://github.com/gbprod/nord.nvim/,,gbprod-nord
+https://github.com/Teatek/gdscript-extended-lsp.nvim/,HEAD,
 https://github.com/David-Kunz/gen.nvim/,HEAD,
 https://github.com/jsfaint/gen_tags.vim/,,
 https://github.com/gentoo/gentoo-syntax/,,
