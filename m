From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-textobj-xmlattr: init at 0.1.1
Date: Fri, 09 Oct 2026 21:00:10 +0000
Message-ID: <572240.patch.dfa80c49698c@nixpkgs.nixlore.dev>
In-Reply-To: <572240@nixpkgs.nixlore.dev>
References: <572240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572240/commits/dfa80c49698ce0d30b45c5ff302818212b1c964f
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b50aa7db8340..62fdc1c76011 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -24817,6 +24817,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-textobj-xmlattr = buildVimPlugin {
+    pname = "vim-textobj-xmlattr";
+    version = "0.1.1";
+    src = fetchFromGitHub {
+      owner = "whatyouhide";
+      repo = "vim-textobj-xmlattr";
+      tag = "0.1.1";
+      hash = "sha256-EFn7Ql7SFWwcjR5WdQkl2/lJZY9qZN9ml6625lGtTzY=";
+    };
+    meta.homepage = "https://github.com/whatyouhide/vim-textobj-xmlattr/";
+    meta.license = getLicenseFromSpdxId "WTFPL";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-textobj-variable-segment = buildVimPlugin {
     pname = "vim-textobj-variable-segment";
     version = "0-unstable-2024-09-06";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1e6988a37078..3d1e838b9697 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1770,6 +1770,7 @@ https://github.com/kana/vim-textobj-line/,,
 https://github.com/osyo-manga/vim-textobj-multiblock/,,
 https://github.com/preservim/vim-textobj-quote/,,
 https://github.com/kana/vim-textobj-user/,,
+https://github.com/whatyouhide/vim-textobj-xmlattr/,,
 https://github.com/Julian/vim-textobj-variable-segment/,,
 https://github.com/thinca/vim-themis/,,
 https://github.com/tmux-plugins/vim-tmux/,,
