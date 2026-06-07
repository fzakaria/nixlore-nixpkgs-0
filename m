From: "Rahul Kochar" <rkochar9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.coop-nvim: init at 0-unstable-2026-04-20
Date: Sun, 07 Jun 2026 21:26:52 +0000
Message-ID: <529263.patch.5515697d94c7@nixpkgs.nixlore.dev>
In-Reply-To: <529263@nixpkgs.nixlore.dev>
References: <529263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529263/commits/5515697d94c7efa871b43fd5ab5778137465e219
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gregorias/coop.nvim
---
 .../editors/vim/plugins/generated.nix           | 17 ++++++++++++++++-
 .../editors/vim/plugins/vim-plugin-names        |  3 ++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 835b73604809..964e3e5c6a80 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4043,6 +4043,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  coop-nvim = buildVimPlugin {
+    pname = "coop.nvim";
+    version = "0-unstable-2026-04-20";
+    src = fetchFromGitHub {
+      owner = "gregorias";
+      repo = "coop.nvim";
+      rev = "b156e541316aee14be4ae64c93ed8bddb6d03bc1";
+      hash = "sha256-S6iGmdakI714Im0tetgfASbe0K4/olYsjj26+WP+rSU=";
+    };
+    meta.homepage = "https://github.com/gregorias/coop.nvim/";
+    meta.license = getLicenseFromSpdxId "GPL-3.0-only";
+    meta.hydraPlatforms = [ ];
+  };
+
   copilot-cmp = buildVimPlugin {
     pname = "copilot-cmp";
     version = "0-unstable-2024-12-11";
@@ -7316,9 +7330,10 @@ final: prev: {
       owner = "Zeioth";
       repo = "heirline-components.nvim";
       rev = "5ea9a16286c01b7c36d58c91903d1f8ff0b7ddeb";
-      sha256 = "0gij9c9qgmqc99fnqnvp6icxp32q0wkz536ric2x5vpbqlzsdkik";
+      hash = "sha256-M86mP8Xr7tIFi9mM8icHWIzbWTR3W2xdSgzXhxNLMj4=";
     };
     meta.homepage = "https://github.com/Zeioth/heirline-components.nvim/";
+    meta.license = unfree;
     meta.hydraPlatforms = [ ];
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 8d8cdbcf3156..72ebe6e41180 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -287,6 +287,7 @@ https://github.com/niklasdewally/conjure.nvim/,,
 https://github.com/wellle/context.vim/,,
 https://github.com/Shougo/context_filetype.vim/,,
 https://github.com/banjo/contextfiles.nvim/,,
+https://github.com/gregorias/coop.nvim/,,
 https://github.com/zbirenbaum/copilot-cmp/,,
 https://github.com/copilotlsp-nvim/copilot-lsp/,,
 https://github.com/AndreM222/copilot-lualine/,,
@@ -520,8 +521,8 @@ https://github.com/wenzel-hoffman/haskell-with-unicode.vim/,,
 https://github.com/travitch/hasksyn/,,
 https://github.com/StackInTheWild/headhunter.nvim/,,
 https://github.com/lukas-reineke/headlines.nvim/,,
-https://github.com/rebelot/heirline.nvim/,,
 https://github.com/Zeioth/heirline-components.nvim/,,
+https://github.com/rebelot/heirline.nvim/,,
 https://github.com/qvalentin/helm-ls.nvim/,,
 https://github.com/OXY2DEV/helpview.nvim/,,
 https://github.com/RaafatTurki/hex.nvim/,,
