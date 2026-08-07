From: "PierreBorine" <git@thecakeis.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.md-table-tidy-nvim: init at 0-unstable-2026-02-23
Date: Fri, 07 Aug 2026 19:22:49 +0000
Message-ID: <550282.patch.cf01678255b4@nixpkgs.nixlore.dev>
In-Reply-To: <550282@nixpkgs.nixlore.dev>
References: <550282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550282/commits/cf01678255b422d6457c133b4f6d9484d757e3de
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timantipov/md-table-tidy.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0e23dc5ca10c..0228e57cc957 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9815,6 +9815,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  md-table-tidy-nvim = buildVimPlugin {
+    pname = "md-table-tidy.nvim";
+    version = "0-unstable-2026-02-23";
+    src = fetchFromGitHub {
+      owner = "timantipov";
+      repo = "md-table-tidy.nvim";
+      rev = "e094d694e9ca97908fe311145b36664556e7c3c2";
+      hash = "sha256-vrsUk8VaivL7ZDTArJ7RkW4nW+Rl2o/FcaKH/NUfW+8=";
+    };
+    meta.homepage = "https://github.com/timantipov/md-table-tidy.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   mediawiki-vim = buildVimPlugin {
     pname = "mediawiki.vim";
     version = "0.2-unstable-2015-11-15";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 13a1053997e7..2072c594eab1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -699,6 +699,7 @@ https://github.com/kaicataldo/material.vim/,,
 https://github.com/mattn/calendar-vim/,,mattn-calendar-vim
 https://github.com/vim-scripts/mayansmoke/,,
 https://github.com/ravitemer/mcphub.nvim/,,
+https://github.com/timantipov/md-table-tidy.nvim/,,
 https://github.com/chikamichi/mediawiki.vim/,,
 https://github.com/savq/melange-nvim/,,
 https://github.com/mellow-theme/mellow.nvim/,,
