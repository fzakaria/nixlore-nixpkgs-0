From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] vimPlugins.confetti-vim-syntax: init at 0.1.0
Date: Sat, 02 May 2026 12:15:15 +0000
Message-ID: <515858.patch.3ebf42498739@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/3ebf42498739e785cc055ac102d2f3e511732e7a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unclechu/confetti-vim-syntax
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 728a87ec658c..16721c2a799b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4015,6 +4015,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  confetti-vim-syntax = buildVimPlugin {
+    pname = "confetti-vim-syntax";
+    version = "0.1.0";
+    src = fetchFromGitHub {
+      owner = "unclechu";
+      repo = "confetti-vim-syntax";
+      tag = "v0.1.0";
+      hash = "sha256-1aUmEG2x+WsrjL+6Tixoh4rzx1PeCBw2JxyWuh6qxjA=";
+    };
+    meta.homepage = "https://github.com/unclechu/confetti-vim-syntax/";
+    meta.license = getLicenseFromSpdxId "Unlicense";
+    meta.hydraPlatforms = [ ];
+  };
+
   conflict-marker-vim = buildVimPlugin {
     pname = "conflict-marker.vim";
     version = "0-unstable-2024-05-20";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 3dd6d371b62b..c8e7efd0cb1b 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -285,6 +285,7 @@ https://github.com/Zeioth/compiler.nvim/,,
 https://github.com/steelsojka/completion-buffers/,,
 https://github.com/nvim-lua/completion-nvim/,,
 https://github.com/chikatoike/concealedyank.vim/,,
+https://github.com/unclechu/confetti-vim-syntax/,,
 https://github.com/rhysd/conflict-marker.vim/,,
 https://github.com/niekdomi/conflict.nvim/,,
 https://github.com/stevearc/conform.nvim/,,
