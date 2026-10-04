From: "sia" <sia@nixos>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.carderne-pi-nvim: init at 0.2.5
Date: Sun, 04 Oct 2026 04:11:35 +0000
Message-ID: <570050.patch.47d830db3fca@nixpkgs.nixlore.dev>
In-Reply-To: <570050@nixpkgs.nixlore.dev>
References: <570050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570050/commits/47d830db3fca6d975170e43fecc89c5593629690
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/carderne/pi-nvim

Assisted-by: Pi 0.86.1 (deepseek-flash)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ae106d4c359c..ff5479391377 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2323,6 +2323,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  carderne-pi-nvim = buildVimPlugin {
+    pname = "carderne-pi-nvim";
+    version = "0.2.5";
+    src = fetchFromGitHub {
+      owner = "carderne";
+      repo = "pi-nvim";
+      tag = "v0.2.5";
+      hash = "sha256-1ZpHYfpgdezwM5go5KAPhjPeKDIgKgmVSCVGgbPv63o=";
+    };
+    meta.homepage = "https://github.com/carderne/pi-nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   catppuccin-nvim = buildVimPlugin {
     pname = "catppuccin-nvim";
     version = "2.0.0";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index df6b7cf01803..a6e2b9e093b9 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -164,6 +164,7 @@ https://github.com/kwkarlwang/bufresize.nvim/,,
 https://github.com/bullets-vim/bullets.vim/,,
 https://github.com/itchyny/calendar.vim/,,
 https://github.com/bkad/camelcasemotion/,,
+https://github.com/carderne/pi-nvim/,,carderne-pi-nvim
 https://github.com/catppuccin/nvim/,,catppuccin-nvim
 https://github.com/catppuccin/vim/,,catppuccin-vim
 https://github.com/tyru/caw.vim/,,
