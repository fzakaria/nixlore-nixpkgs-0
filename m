From: "Tomas Rivera" <137088692+Totorile1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.garbage-day-nvim: init at 1.4.0-unstable-2026-02-25
Date: Tue, 07 Apr 2026 10:30:42 +0000
Message-ID: <507562.patch.093fee9fd69a@nixpkgs.nixlore.dev>
In-Reply-To: <507562@nixpkgs.nixlore.dev>
References: <507562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507562/commits/093fee9fd69a690608557bb58ba381de70fdcf78
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Zeioth/garbage-day.nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e935b8fd770f..ff92e39084da 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5774,6 +5774,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  garbage-day-nvim = buildVimPlugin {
+    pname = "garbage-day.nvim";
+    version = "1.4.0-unstable-2026-02-25";
+    src = fetchFromGitHub {
+      owner = "Zeioth";
+      repo = "garbage-day.nvim";
+      rev = "2fcc56556281de8ee871a5f3beb9db7ab747ef32";
+      hash = "sha256-GabA9whTRQpBbQjc5pyGGVnehBG2i+lwiqJLx31tTLE=";
+    };
+    meta.homepage = "https://github.com/Zeioth/garbage-day.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   gbprod-nord = buildVimPlugin {
     pname = "gbprod-nord";
     version = "1.1.0-unstable-2025-10-15";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 80cdd6b3bd66..fbd9783eee4d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -442,6 +442,7 @@ https://github.com/monkoose/fzf-hoogle.vim/,HEAD,
 https://github.com/gfanto/fzf-lsp.nvim/,,
 https://github.com/junegunn/fzf.vim/,,
 https://github.com/NTBBloodbath/galaxyline.nvim/,,
+https://github.com/Zeioth/garbage-day.nvim/,HEAD,
 https://github.com/gbprod/nord.nvim/,,gbprod-nord
 https://github.com/Teatek/gdscript-extended-lsp.nvim/,HEAD,
 https://github.com/David-Kunz/gen.nvim/,HEAD,
