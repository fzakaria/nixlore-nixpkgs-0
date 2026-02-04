From: "vinylen" <victor@viclab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.koda-nvim: init at 2.6.0-unstable-2026-02-04
Date: Wed, 04 Feb 2026 12:44:11 +0000
Message-ID: <486906.patch.029d041a0100@nixpkgs.nixlore.dev>
In-Reply-To: <486906@nixpkgs.nixlore.dev>
References: <486906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486906/commits/029d041a01003baa40b4e2e08eb4c56b2b1bb1ba
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oskarnurm/koda.nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0bc97cbeb934..25dc8db4a358 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7337,6 +7337,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  koda-nvim = buildVimPlugin {
+    pname = "koda.nvim";
+    version = "2.6.0-unstable-2026-02-04";
+    src = fetchFromGitHub {
+      owner = "oskarnurm";
+      repo = "koda.nvim";
+      rev = "9c69db5df7f1a82851d87fdac5b37a469213ac16";
+      hash = "sha256-Zcp7TKuAa7CvlDUv/9iFiuR3X68mPoug5EgsUhmtkkA=";
+    };
+    meta.homepage = "https://github.com/oskarnurm/koda.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   kommentary = buildVimPlugin {
     pname = "kommentary";
     version = "1.0-unstable-2023-11-29";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 01b20d9e0f26..db0893d34ab9 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -563,6 +563,7 @@ https://github.com/mikesmithgh/kitty-scrollback.nvim/,HEAD,
 https://github.com/serenevoid/kiwi.nvim/,HEAD,
 https://github.com/kmonad/kmonad-vim/,,
 https://github.com/frabjous/knap/,HEAD,
+https://github.com/oskarnurm/koda.nvim/,HEAD,
 https://github.com/b3nj5m1n/kommentary/,,
 https://github.com/udalov/kotlin-vim/,,
 https://github.com/mistweaverco/kulala.nvim/,HEAD,
