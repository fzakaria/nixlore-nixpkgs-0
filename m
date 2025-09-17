From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.direnv-nvim: init at 2025-08-26
Date: Wed, 17 Sep 2025 17:50:03 +0000
Message-ID: <443817.patch.0cbe0784ccd7@nixpkgs.nixlore.dev>
In-Reply-To: <443817@nixpkgs.nixlore.dev>
References: <443817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443817/commits/0cbe0784ccd74b8a3409e3b7d65721d0bff84355
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7155d0ea7620..3de019f77a7f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4641,6 +4641,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  direnv-nvim = buildVimPlugin {
+    pname = "direnv.nvim";
+    version = "2025-08-26";
+    src = fetchFromGitHub {
+      owner = "actionshrimp";
+      repo = "direnv.nvim";
+      rev = "8a6d69b3a21928d54228f921bdee92b6839f25a1";
+      sha256 = "1kcwhl9a6fnk7fgz5qysjfza6fqs3qz60i5s2wy31dznkinsc7xb";
+    };
+    meta.homepage = "https://github.com/actionshrimp/direnv.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   direnv-vim = buildVimPlugin {
     pname = "direnv.vim";
     version = "2023-12-02";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0bc18b86bbc7..7523a2401465 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -355,6 +355,7 @@ https://github.com/3rd/diagram.nvim/,HEAD,
 https://github.com/monaqa/dial.nvim/,HEAD,
 https://github.com/sindrets/diffview.nvim/,,
 https://github.com/elihunter173/dirbuf.nvim/,HEAD,
+https://github.com/actionshrimp/direnv.nvim/,HEAD,
 https://github.com/direnv/direnv.vim/,,
 https://github.com/chipsenkbeil/distant.nvim/,HEAD,
 https://github.com/doki-theme/doki-theme-vim/,,
