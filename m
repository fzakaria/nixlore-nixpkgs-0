From: "Ohjne" <er@le.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gruvbox-alabaster-nvim: init at 2025-12-08
Date: Sun, 14 Dec 2025 03:04:01 +0000
Message-ID: <470596.patch.960d82bfc44f@nixpkgs.nixlore.dev>
In-Reply-To: <470596@nixpkgs.nixlore.dev>
References: <470596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470596/commits/960d82bfc44f817c56c7ecd9284cf0f294e0a4ad
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5a590676409b..e21822600e14 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6036,6 +6036,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  gruvbox-alabaster-nvim = buildVimPlugin {
+    pname = "gruvbox-alabaster.nvim";
+    version = "2025-12-08";
+    src = fetchFromGitHub {
+      owner = "Xoconoch";
+      repo = "gruvbox-alabaster.nvim";
+      rev = "246822279aa2c23b9374c5aee8ee71dbc06d26e6";
+      sha256 = "0l5r429al3m6l65lvq6mlvbgpga8081swpigixhbm5sw728npfhz";
+    };
+    meta.homepage = "https://github.com/Xoconoch/gruvbox-alabaster.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   gruvbox-baby = buildVimPlugin {
     pname = "gruvbox-baby";
     version = "2024-01-25";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index df818b9d1532..4a569fc7aeae 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -462,6 +462,7 @@ https://github.com/liuchengxu/graphviz.vim/,,
 https://github.com/cbochs/grapple.nvim/,HEAD,
 https://github.com/blazkowolf/gruber-darker.nvim/,,
 https://github.com/morhetz/gruvbox/,,
+https://github.com/Xoconoch/gruvbox-alabaster.nvim/,HEAD,
 https://github.com/luisiacc/gruvbox-baby/,HEAD,
 https://github.com/gruvbox-community/gruvbox/,,gruvbox-community
 https://github.com/eddyekofo94/gruvbox-flat.nvim/,,
