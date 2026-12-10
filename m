From: "Tobias Langendorf" <junglerobba@jngl.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.intellij-lsp-nvim: init at 0-unstable-2026-12-10
Date: Thu, 10 Dec 2026 21:21:22 +0000
Message-ID: <600503.patch.ce8578da1483@nixpkgs.nixlore.dev>
In-Reply-To: <600503@nixpkgs.nixlore.dev>
References: <600503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600503/commits/ce8578da14837835f6db8a080b46aba154c7f35c
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jetbrains/intellij-lsp.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ecc13e4ebf55..0d6bf7a9dbf0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8123,6 +8123,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  intellij-lsp-nvim = buildVimPlugin {
+    pname = "intellij-lsp.nvim";
+    version = "0-unstable-2026-12-10";
+    src = fetchFromGitHub {
+      owner = "jetbrains";
+      repo = "intellij-lsp.nvim";
+      rev = "095fc241a2bd2345588066465fad129f117758c4";
+      hash = "sha256-+/+Kha0s/IAh4Z+NwS961H0lW5By9bpku03RmkwxnGU=";
+    };
+    meta.homepage = "https://github.com/jetbrains/intellij-lsp.nvim/";
+    meta.license = getLicenseFromSpdxId "Apache-2.0";
+    meta.hydraPlatforms = [ ];
+  };
+
   intellitab-nvim = buildVimPlugin {
     pname = "intellitab.nvim";
     version = "1.0-unstable-2025-03-18";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ba8b8a4fac21..c7b3271fe9c6 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -578,6 +578,7 @@ https://github.com/arsham/indent-tools.nvim/,,
 https://github.com/Yggdroot/indentLine/,,
 https://github.com/ciaranm/inkpot/,,
 https://github.com/jbyuki/instant.nvim/,,
+https://github.com/jetbrains/intellij-lsp.nvim/,,
 https://github.com/pta2002/intellitab.nvim/,,
 https://github.com/parsonsmatt/intero-neovim/,,
 https://github.com/keith/investigate.vim/,,
