From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.devexcuses-nvim: init at 0-unstable-2026-03-11
Date: Wed, 11 Mar 2026 19:55:02 +0000
Message-ID: <499011.patch.beba69426e8d@nixpkgs.nixlore.dev>
In-Reply-To: <499011@nixpkgs.nixlore.dev>
References: <499011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499011/commits/beba69426e8d2ff4c5d8dd93b9fb57a3673749e8
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mahyarmirrashed/devexcuses.nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index aea54c3e4205..5f349b3dd62b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4588,6 +4588,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  devexcuses-nvim = buildVimPlugin {
+    pname = "devexcuses.nvim";
+    version = "0-unstable-2026-03-11";
+    src = fetchFromGitHub {
+      owner = "mahyarmirrashed";
+      repo = "devexcuses.nvim";
+      rev = "0bd585fd00f2c2290d541a8846a6649c1b71854a";
+      hash = "sha256-Mz5FeZzFPaPGvzWAKLUhvJtnB1hW1kW0vTGArMTc2nc=";
+    };
+    meta.homepage = "https://github.com/mahyarmirrashed/devexcuses.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   dhall-vim = buildVimPlugin {
     pname = "dhall-vim";
     version = "0-unstable-2024-05-18";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ebfc5d978792..b928adf9c438 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -351,6 +351,7 @@ https://github.com/deoplete-plugins/deoplete-zsh/,,
 https://github.com/Shougo/deoplete.nvim/,,
 https://github.com/maskudo/devdocs.nvim/,HEAD,
 https://github.com/rhysd/devdocs.vim/,,
+https://github.com/mahyarmirrashed/devexcuses.nvim/,HEAD,
 https://github.com/vmchale/dhall-vim/,,
 https://github.com/dgagn/diagflow.nvim/,HEAD,
 https://github.com/onsails/diaglist.nvim/,,
