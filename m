From: "fjij" <30779570+fjij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.ember-nvim: init at 0-unstable-2026-05-13
Date: Mon, 15 Jun 2026 00:12:25 +0000
Message-ID: <531820.patch.0c851244567f@nixpkgs.nixlore.dev>
In-Reply-To: <531820@nixpkgs.nixlore.dev>
References: <531820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531820/commits/0c851244567fb214d51d6f83e97cf43c2effc4a2
X-GitHub-Login: fjij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ember-theme/nvim

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index bfde5100281c..6f54e2e74dc3 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5628,6 +5628,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  ember-nvim = buildVimPlugin {
+    pname = "ember-nvim";
+    version = "0-unstable-2026-05-13";
+    src = fetchFromGitHub {
+      owner = "ember-theme";
+      repo = "nvim";
+      rev = "7365b8dede43a82ed1df741275b75333422e5402";
+      hash = "sha256-JJct0gFQYYTVamgxjvIxk3IgqsTB8PdU1tGyQYeJWdQ=";
+    };
+    meta.homepage = "https://github.com/ember-theme/nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   emmet-vim = buildVimPlugin {
     pname = "emmet-vim";
     version = "0-unstable-2026-03-24";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index aa0ff553697b..62b60bd3b187 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -400,6 +400,7 @@ https://github.com/elixir-tools/elixir-tools.nvim/,,
 https://github.com/elmcast/elm-vim/,,
 https://github.com/dmix/elvish.vim/,,
 https://github.com/embark-theme/vim/,,embark-vim
+https://github.com/ember-theme/nvim/,,ember-nvim
 https://github.com/mattn/emmet-vim/,,
 https://github.com/vim-scripts/emodeline/,,
 https://github.com/ovk/endec.nvim/,,
