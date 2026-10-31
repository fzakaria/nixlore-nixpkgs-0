From: "farbzen" <dev@farbzen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.pentatonic-nvim: init at 0-unstable-2026-10-31
Date: Sat, 31 Oct 2026 19:24:32 +0000
Message-ID: <581501.patch.c05b8bd5d5ff@nixpkgs.nixlore.dev>
In-Reply-To: <581501@nixpkgs.nixlore.dev>
References: <581501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581501/commits/c05b8bd5d5ff6dd8215d31b9783125cf7605dfd1
X-GitHub-Login: farbzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/farbzen/pentatonic.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e39dae4d31a0..491c2c4db3e4 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15120,6 +15120,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  pentatonic-nvim = buildVimPlugin {
+    pname = "pentatonic.nvim";
+    version = "0-unstable-2026-10-31";
+    src = fetchFromGitHub {
+      owner = "farbzen";
+      repo = "pentatonic.nvim";
+      rev = "fe3c350795baa9a7cabd1a9fa37198c6a4c30f05";
+      hash = "sha256-aahik42orj0OfyaSY43Ln14MaDosT92j8cWjUv6gyfI=";
+    };
+    meta.homepage = "https://github.com/farbzen/pentatonic.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   perfanno-nvim = buildVimPlugin {
     pname = "perfanno.nvim";
     version = "0-unstable-2026-01-20";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index a2f733044c42..7d89ff098e9f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1078,6 +1078,7 @@ https://github.com/lewis6991/pckr.nvim/,,
 https://github.com/tmsvg/pear-tree/,,
 https://github.com/steelsojka/pears.nvim/,,
 https://github.com/toppair/peek.nvim/,,
+https://github.com/farbzen/pentatonic.nvim/,,
 https://github.com/t-troebst/perfanno.nvim/,,
 https://github.com/olimorris/persisted.nvim/,,
 https://github.com/folke/persistence.nvim/,,
