From: "Michael Lohmann" <git@lohmann.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim/plugins/vim-plugin-names: use development branch for nvim-treesitter
Date: Tue, 29 Jul 2025 15:40:38 +0000
Message-ID: <429397.patch.8ec830f8e4ec@nixpkgs.nixlore.dev>
In-Reply-To: <429397@nixpkgs.nixlore.dev>
References: <429397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429397/commits/8ec830f8e4ece8de0aa70c433abb8a6787e7d891
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They switched the development branch from `master` to `main`, but did
not update the default branch:
https://github.com/nvim-treesitter/nvim-treesitter/issues/8044
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 615a6932b7a3..6dbf7faf2bc9 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -880,7 +880,7 @@ https://github.com/norcalli/nvim-terminal.lua/,,
 https://github.com/klen/nvim-test/,,
 https://github.com/chrisgrieser/nvim-tinygit/,HEAD,
 https://github.com/nvim-tree/nvim-tree.lua/,,
-https://github.com/nvim-treesitter/nvim-treesitter/,,
+https://github.com/nvim-treesitter/nvim-treesitter/,main,
 https://github.com/nvim-treesitter/nvim-treesitter-context/,,
 https://github.com/RRethy/nvim-treesitter-endwise/,HEAD,
 https://github.com/theHamsta/nvim-treesitter-pairs/,HEAD,
