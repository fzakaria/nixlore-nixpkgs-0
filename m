From: "farbzen" <dev@farbzen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.tacho-nvim: init at 0.1.0
Date: Sun, 01 Nov 2026 03:24:53 +0000
Message-ID: <581632.patch.b0274ffaca51@nixpkgs.nixlore.dev>
In-Reply-To: <581632@nixpkgs.nixlore.dev>
References: <581632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581632/commits/b0274ffaca5108e93e2afd508a1b566d978de0a9
X-GitHub-Login: farbzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/farbzen/tacho.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e39dae4d31a0..54416c7d7552 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -17433,6 +17433,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  tacho-nvim = buildVimPlugin {
+    pname = "tacho.nvim";
+    version = "0.1.0";
+    src = fetchFromGitHub {
+      owner = "farbzen";
+      repo = "tacho.nvim";
+      tag = "v0.1.0";
+      hash = "sha256-lJbf9T6EsVYSadYn1aRprFgVWtwe7CEqdnCmUUE9K1M=";
+    };
+    meta.homepage = "https://github.com/farbzen/tacho.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   tagalong-vim = buildVimPlugin {
     pname = "tagalong.vim";
     version = "0.2.2-unstable-2026-09-30";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index a2f733044c42..1afd0cdb7064 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1243,6 +1243,7 @@ https://github.com/gcmt/taboo.vim/,,
 https://github.com/abecodes/tabout.nvim/,,
 https://github.com/Shougo/tabpagebuffer.vim/,,
 https://github.com/godlygeek/tabular/,,
+https://github.com/farbzen/tacho.nvim/,,
 https://github.com/AndrewRadev/tagalong.vim/,,
 https://github.com/preservim/tagbar/,,
 https://github.com/vim-scripts/taglist.vim/,,
