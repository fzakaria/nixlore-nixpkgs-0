From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-colors-paramount: init at 0-unstable-2018-10-02
Date: Mon, 12 Jan 2026 00:48:29 +0000
Message-ID: <479192.patch.b6a41ac1a7ca@nixpkgs.nixlore.dev>
In-Reply-To: <479192@nixpkgs.nixlore.dev>
References: <479192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479192/commits/b6a41ac1a7ca5a89a7b3a004b1bb889a320f447a
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/owickstrom/vim-colors-paramount
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 51287d540fa6..019d530e0096 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -17602,6 +17602,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-colors-paramount = buildVimPlugin {
+    pname = "vim-colors-paramount";
+    version = "0-unstable-2018-10-02";
+    src = fetchFromGitHub {
+      owner = "owickstrom";
+      repo = "vim-colors-paramount";
+      rev = "a5601d36fb6932e8d1a6f8b37b179a99b1456798";
+      hash = "sha256-j9nMjKYK7bqrGHprYp0ddLEWs1CNMudxXD13sOROVmY=";
+    };
+    meta.homepage = "https://github.com/owickstrom/vim-colors-paramount/";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-colors-solarized = buildVimPlugin {
     pname = "vim-colors-solarized";
     version = "0-unstable-2011-05-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 417fa51ecd85..d2e8b21a98f3 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1352,6 +1352,7 @@ https://github.com/tomasiser/vim-code-dark/,,
 https://github.com/google/vim-codefmt/,,
 https://github.com/kchmck/vim-coffee-script/,,
 https://github.com/kalbasit/vim-colemak/,,
+https://github.com/owickstrom/vim-colors-paramount/,HEAD,
 https://github.com/altercation/vim-colors-solarized/,,
 https://github.com/flazz/vim-colorschemes/,,
 https://github.com/jonbri/vim-colorstepper/,,
