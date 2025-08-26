From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-rhai: init at 2022-07-16
Date: Tue, 26 Aug 2025 01:52:31 +0000
Message-ID: <436975.patch.b339519d0628@nixpkgs.nixlore.dev>
In-Reply-To: <436975@nixpkgs.nixlore.dev>
References: <436975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436975/commits/b339519d06285ddef3705117368ddc17eff1a6e1
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add vim-rhai plugin (https://github.com/rhaiscript/vim-rhai) which
provides syntax highlighting for the Rhai scripting language.

Closes https://github.com/NixOS/nixpkgs/issues/433005
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 78c064422cec..824bc77bab26 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -20126,6 +20126,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-rhai = buildVimPlugin {
+    pname = "vim-rhai";
+    version = "2022-07-16";
+    src = fetchFromGitHub {
+      owner = "rhaiscript";
+      repo = "vim-rhai";
+      rev = "b0585e2c92a4a64edcd060836ae41d1e698ebc20";
+      sha256 = "0m36d7f2zkb5197k3gfjdhidpl2j50y2n2ywg1mxv4a55b06vfbh";
+    };
+    meta.homepage = "https://github.com/rhaiscript/vim-rhai/";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-rhubarb = buildVimPlugin {
     pname = "vim-rhubarb";
     version = "2025-06-27";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 530c56e0394f..4a25393ce569 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1545,6 +1545,7 @@ https://github.com/tpope/vim-ragtag/,,
 https://github.com/tpope/vim-rails/,,
 https://github.com/jordwalke/vim-reasonml/,,
 https://github.com/tpope/vim-repeat/,,
+https://github.com/rhaiscript/vim-rhai/,,
 https://github.com/tpope/vim-rhubarb/,,
 https://github.com/airblade/vim-rooter/,,
 https://github.com/tpope/vim-rsi/,,
