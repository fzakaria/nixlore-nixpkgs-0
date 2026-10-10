From: "sia" <sia@nixos>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-dadbod-manager-ui: init at 0-unstable-2026-10-10
Date: Sat, 10 Oct 2026 22:20:28 +0000
Message-ID: <572624.patch.d130d13e1456@nixpkgs.nixlore.dev>
In-Reply-To: <572624@nixpkgs.nixlore.dev>
References: <572624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572624/commits/d130d13e1456b691483597a268978452ec69f400
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sergioia-dev/vim-dadbod-manager-ui

Assisted-by: Pi 0.86.1 (deepseek-flash)
---
 .../editors/vim/plugins/generated.nix         | 70 +++++++++++--------
 .../editors/vim/plugins/overrides.nix         | 10 +++
 .../editors/vim/plugins/vim-plugin-names      |  5 +-
 3 files changed, 55 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0254b17d5cd6..3f37ab3cd919 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -122,20 +122,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  filemarks-nvim = buildVimPlugin {
-    pname = "filemarks.nvim";
-    version = "1.6.0";
-    src = fetchFromGitHub {
-      owner = "anoopkcn";
-      repo = "filemarks.nvim";
-      tag = "1.6.0";
-      hash = "sha256-qSHHsBb7MAceNV3QnZiTFN4d1i2zH8CItlzQWsYNjno=";
-    };
-    meta.homepage = "https://github.com/anoopkcn/filemarks.nvim/";
-    meta.license = getLicenseFromSpdxId "MIT";
-    meta.hydraPlatforms = [ ];
-  };
-
   FTerm-nvim = buildVimPlugin {
     pname = "FTerm.nvim";
     version = "0-unstable-2022-11-13";
@@ -6063,6 +6049,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  filemarks-nvim = buildVimPlugin {
+    pname = "filemarks.nvim";
+    version = "1.6.0";
+    src = fetchFromGitHub {
+      owner = "anoopkcn";
+      repo = "filemarks.nvim";
+      tag = "1.6.0";
+      hash = "sha256-qSHHsBb7MAceNV3QnZiTFN4d1i2zH8CItlzQWsYNjno=";
+    };
+    meta.homepage = "https://github.com/anoopkcn/filemarks.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   filemention-nvim = buildVimPlugin {
     pname = "filemention.nvim";
     version = "0-unstable-2026-05-30";
@@ -20603,6 +20603,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-dadbod-manager-ui = buildVimPlugin {
+    pname = "vim-dadbod-manager-ui";
+    version = "0-unstable-2026-10-10";
+    src = fetchFromGitHub {
+      owner = "sergioia-dev";
+      repo = "vim-dadbod-manager-ui";
+      rev = "c77720f80c9c90aff34a57965f07675b1c961c01";
+      hash = "sha256-9epRIRa0ERNjybAnVC6+MQBTkIiaFI61y/8YQxOfc2I=";
+    };
+    meta.homepage = "https://github.com/sergioia-dev/vim-dadbod-manager-ui/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-dadbod-ui = buildVimPlugin {
     pname = "vim-dadbod-ui";
     version = "0-unstable-2026-06-19";
@@ -24831,20 +24845,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  vim-textobj-xmlattr = buildVimPlugin {
-    pname = "vim-textobj-xmlattr";
-    version = "0.1.1";
-    src = fetchFromGitHub {
-      owner = "whatyouhide";
-      repo = "vim-textobj-xmlattr";
-      tag = "0.1.1";
-      hash = "sha256-EFn7Ql7SFWwcjR5WdQkl2/lJZY9qZN9ml6625lGtTzY=";
-    };
-    meta.homepage = "https://github.com/whatyouhide/vim-textobj-xmlattr/";
-    meta.license = getLicenseFromSpdxId "WTFPL";
-    meta.hydraPlatforms = [ ];
-  };
-
   vim-textobj-variable-segment = buildVimPlugin {
     pname = "vim-textobj-variable-segment";
     version = "0-unstable-2024-09-06";
@@ -24859,6 +24859,20 @@ final: prev: {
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
   vim-themis = buildVimPlugin {
     pname = "vim-themis";
     version = "1.7.0-unstable-2025-08-29";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2d7db76b1f32..6b813a6772d1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5118,6 +5118,16 @@ assertNoAdditions {
     };
   });
 
+  vim-dadbod-manager-ui = super.vim-dadbod-manager-ui.overrideAttrs {
+    # Only vim-dadbod: the drawer this plugin extends is vendored, and upstream
+    # states that a separate vim-dadbod-ui "must not be installed next to it",
+    # so it is deliberately not listed here.
+    dependencies = [ self.vim-dadbod ];
+
+    doInstallCheck = true;
+    vimCommandCheck = "DBManager";
+  };
+
   vim-dadbod-ui = super.vim-dadbod-ui.overrideAttrs {
     dependencies = [ self.vim-dadbod ];
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 07a699ba53d5..7ade42295186 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -7,7 +7,6 @@ https://github.com/vim-scripts/Colour-Sampler-Pack/,,
 https://github.com/CopilotC-Nvim/CopilotChat.nvim/,,
 https://github.com/whonore/Coqtail/,,
 https://github.com/vim-scripts/DoxygenToolkit.vim/,,
-https://github.com/anoopkcn/filemarks.nvim/,,
 https://github.com/numToStr/FTerm.nvim/,,
 https://github.com/antoinemadec/FixCursorHold.nvim/,,
 https://github.com/Aaronik/GPTModels.nvim/,,
@@ -431,6 +430,7 @@ https://github.com/micampe/fennel.vim/,,
 https://github.com/wincent/ferret/,,
 https://github.com/bogado/file-line/,,
 https://github.com/lewis6991/fileline.nvim/,,
+https://github.com/anoopkcn/filemarks.nvim/,,
 https://github.com/not-manu/filemention.nvim/,,
 https://github.com/VonHeikemen/fine-cmdline.nvim/,,
 https://github.com/glacambre/firenvim/,,
@@ -1469,6 +1469,7 @@ https://github.com/itchyny/vim-cursorword/,,
 https://github.com/ehamberg/vim-cute-python/,,
 https://github.com/tpope/vim-dadbod/,,
 https://github.com/kristijanhusak/vim-dadbod-completion/,,
+https://github.com/sergioia-dev/vim-dadbod-manager-ui/,,
 https://github.com/kristijanhusak/vim-dadbod-ui/,,
 https://github.com/sunaku/vim-dasht/,,
 https://github.com/ajmwagar/vim-deus/,,
@@ -1771,8 +1772,8 @@ https://github.com/kana/vim-textobj-line/,,
 https://github.com/osyo-manga/vim-textobj-multiblock/,,
 https://github.com/preservim/vim-textobj-quote/,,
 https://github.com/kana/vim-textobj-user/,,
-https://github.com/whatyouhide/vim-textobj-xmlattr/,,
 https://github.com/Julian/vim-textobj-variable-segment/,,
+https://github.com/whatyouhide/vim-textobj-xmlattr/,,
 https://github.com/thinca/vim-themis/,,
 https://github.com/tmux-plugins/vim-tmux/,,
 https://github.com/roxma/vim-tmux-clipboard/,,
