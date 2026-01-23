From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.wildfire-nvim: init at 0-unstable-2025-10-14
Date: Fri, 23 Jan 2026 13:53:02 +0000
Message-ID: <483080.patch.3a9a0bb7db5a@nixpkgs.nixlore.dev>
In-Reply-To: <483080@nixpkgs.nixlore.dev>
References: <483080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483080/commits/3a9a0bb7db5afc7af8f819ac12468d6f5cce78fe
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SUSTech-data/wildfire.nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 320ef4b52cee..36da02bd85d4 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -22805,6 +22805,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  wildfire-nvim = buildVimPlugin {
+    pname = "wildfire.nvim";
+    version = "0-unstable-2025-10-14";
+    src = fetchFromGitHub {
+      owner = "SUSTech-data";
+      repo = "wildfire.nvim";
+      rev = "918a1873c2b8010baa034f373cf28c53ce4f038f";
+      hash = "sha256-HGNBUuUFtZU9ozFsM0X5QadfnK+cEiosQfnnrI6bdtI=";
+    };
+    meta.homepage = "https://github.com/SUSTech-data/wildfire.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   wildfire-vim = buildVimPlugin {
     pname = "wildfire.vim";
     version = "2.0-unstable-2023-07-22";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 860f580027f6..579e7b8c1acd 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1750,6 +1750,7 @@ https://github.com/johnfrankmorgan/whitespace.nvim/,HEAD,
 https://github.com/lervag/wiki-ft.vim/,HEAD,
 https://github.com/lervag/wiki.vim/,HEAD,
 https://github.com/gelguy/wilder.nvim/,,
+https://github.com/SUSTech-data/wildfire.nvim/,HEAD,
 https://github.com/gcmt/wildfire.vim/,,
 https://github.com/fgheng/winbar.nvim/,main,
 https://github.com/anuvyklack/windows.nvim/,,
