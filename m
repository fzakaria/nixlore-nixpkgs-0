From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.yank-path-nvim: init at 0-unstable-2025-12-11
Date: Fri, 27 Mar 2026 17:23:33 +0000
Message-ID: <504164.patch.bf02e7dbe338@nixpkgs.nixlore.dev>
In-Reply-To: <504164@nixpkgs.nixlore.dev>
References: <504164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504164/commits/bf02e7dbe3389ff07539c4b1194ea6f9b6840e08
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 98f1e0bca4b2..ac4ac62574c3 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -23331,6 +23331,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  yank-path-nvim = buildVimPlugin {
+    pname = "yank-path.nvim";
+    version = "0-unstable-2025-12-11";
+    src = fetchFromGitHub {
+      owner = "ywpkwon";
+      repo = "yank-path.nvim";
+      rev = "e660248de1e4c91a760f510fc165c172a19cc1d5";
+      hash = "sha256-z6USTspCiWU6UEP9TyACvzlb4MGEadBKUfxN2vJyeV0=";
+    };
+    meta.homepage = "https://github.com/ywpkwon/yank-path.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   yats-vim = buildVimPlugin {
     pname = "yats.vim";
     version = "0-unstable-2025-12-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 14321bf89165..aa8f4bc9bd22 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1792,6 +1792,7 @@ https://github.com/y9san9/y9nika.nvim/,HEAD,
 https://github.com/someone-stole-my-name/yaml-companion.nvim/,HEAD,
 https://github.com/cwrau/yaml-schema-detect.nvim/,HEAD,
 https://github.com/gbprod/yanky.nvim/,HEAD,
+https://github.com/ywpkwon/yank-path.nvim/,HEAD,
 https://github.com/HerringtonDarkholme/yats.vim/,,
 https://github.com/mikavilpas/yazi.nvim/,HEAD,
 https://github.com/lucasew/yescapsquit.vim/,HEAD,
