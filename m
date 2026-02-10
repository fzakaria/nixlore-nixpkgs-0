From: "Daniel Leviss" <daniel.leviss@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.y9nika-nvim: init at 0-unstable-2026-01-17
Date: Tue, 10 Feb 2026 20:34:04 +0000
Message-ID: <489200.patch.a378749c0156@nixpkgs.nixlore.dev>
In-Reply-To: <489200@nixpkgs.nixlore.dev>
References: <489200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489200/commits/a378749c01560bbf827a5cf65b664cb8ee202b9e
X-GitHub-Login: 0x57F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f8d4ebfbf925..56e0c278a95e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -23128,6 +23128,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  y9nika-nvim = buildVimPlugin {
+    pname = "y9nika.nvim";
+    version = "0-unstable-2026-01-17";
+    src = fetchFromGitHub {
+      owner = "y9san9";
+      repo = "y9nika.nvim";
+      rev = "f7174b7812e60379953a4102d6be20e47995b924";
+      hash = "sha256-bF9tFXLIYzjrMFVyB4FhsuC8eKiEutk7VjFHB+laAt4=";
+    };
+    meta.homepage = "https://github.com/y9san9/y9nika.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   yaml-companion-nvim = buildVimPlugin {
     pname = "yaml-companion.nvim";
     version = "0.1.3-unstable-2024-07-14";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e180427ed44a..f0c7265a3f91 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1776,6 +1776,7 @@ https://github.com/kyza0d/xeno.nvim/,HEAD,
 https://github.com/Mythos-404/xmake.nvim/,HEAD,
 https://github.com/drmingdrmer/xptemplate/,,
 https://github.com/guns/xterm-color-table.vim/,,
+https://github.com/y9san9/y9nika.nvim/,HEAD,
 https://github.com/someone-stole-my-name/yaml-companion.nvim/,HEAD,
 https://github.com/cwrau/yaml-schema-detect.nvim/,HEAD,
 https://github.com/gbprod/yanky.nvim/,HEAD,
