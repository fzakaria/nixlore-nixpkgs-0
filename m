From: "rham" <rileyham@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.bg-nvim: init at 0-unstable-2026-02-18
Date: Sat, 31 Oct 2026 02:13:30 +0000
Message-ID: <581231.patch.da0b6fda8a9b@nixpkgs.nixlore.dev>
In-Reply-To: <581231@nixpkgs.nixlore.dev>
References: <581231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581231/commits/da0b6fda8a9b4fc802585e48033493fd87702e4c
X-GitHub-Login: rileyhammond13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/typicode/bg.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 6ef7c733863e..e39dae4d31a0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1749,6 +1749,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  bg-nvim = buildVimPlugin {
+    pname = "bg.nvim";
+    version = "0-unstable-2026-02-18";
+    src = fetchFromGitHub {
+      owner = "typicode";
+      repo = "bg.nvim";
+      rev = "85da2c68409820466753b50c2e6f699517778a17";
+      hash = "sha256-s9m5OgQpehrkIU6bWj70RDEqvSzlxzpih8sRuQrtdC0=";
+    };
+    meta.homepage = "https://github.com/typicode/bg.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   bigfile-nvim = buildVimPlugin {
     pname = "bigfile.nvim";
     version = "0-unstable-2023-11-06";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 6b56ad4ca5ed..a2f733044c42 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -123,6 +123,7 @@ https://github.com/vim-scripts/bats.vim/,,
 https://github.com/rbgrouleff/bclose.vim/,,
 https://github.com/sontungexpt/better-diagnostic-virtual-text/,,
 https://github.com/max397574/better-escape.nvim/,,
+https://github.com/typicode/bg.nvim/,,
 https://github.com/LunarVim/bigfile.nvim/,,
 https://github.com/metalelf0/black-metal-theme-neovim/,,
 https://github.com/FabijanZulj/blame.nvim/,,
