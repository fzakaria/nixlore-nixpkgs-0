From: "Maxwell Rupp" <maxwell@giglab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.commasemi-nvim: init at 2025-03-06
Date: Thu, 21 Aug 2025 08:52:21 +0000
Message-ID: <435518.patch.db393f2a5c31@nixpkgs.nixlore.dev>
In-Reply-To: <435518@nixpkgs.nixlore.dev>
References: <435518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435518/commits/db393f2a5c31f7bc625d7fbd0d67502a6f25bb9a
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 90196ace947f..f332559c4459 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3130,6 +3130,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  commasemi-nvim = buildVimPlugin {
+    pname = "commasemi.nvim";
+    version = "2025-03-06";
+    src = fetchFromGitHub {
+      owner = "saifulapm";
+      repo = "commasemi.nvim";
+      rev = "cbfa3554e554f0534fcd79de273742a532c0068f";
+      sha256 = "13b334fx6yn1iyijvm7vb6il1zqpzx112rhw6ajp3lvgqanpz23d";
+    };
+    meta.homepage = "https://github.com/saifulapm/commasemi.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   comment-box-nvim = buildVimPlugin {
     pname = "comment-box.nvim";
     version = "2024-02-03";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e5f8e333882e..530c56e0394f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -239,6 +239,7 @@ https://github.com/lilydjwg/colorizer/,,
 https://github.com/Domeee/com.cloudedmountain.ide.neovim/,HEAD,
 https://github.com/mluders/comfy-line-numbers.nvim/,HEAD,
 https://github.com/wincent/command-t/,,
+https://github.com/saifulapm/commasemi.nvim/,HEAD,
 https://github.com/LudoPinelli/comment-box.nvim/,HEAD,
 https://github.com/numtostr/comment.nvim/,,
 https://github.com/rhysd/committia.vim/,,
