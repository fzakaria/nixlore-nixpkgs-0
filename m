From: "Rahul Kochar" <rkochar9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.windline-nvim: init at 1.1.0
Date: Sat, 06 Jun 2026 11:23:32 +0000
Message-ID: <528759.patch.e98b86b0b93b@nixpkgs.nixlore.dev>
In-Reply-To: <528759@nixpkgs.nixlore.dev>
References: <528759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528759/commits/e98b86b0b93bc57f60e34d1aa7759ddcc65a66c4
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/windwp/windline.nvim
---
 .../editors/vim/plugins/generated.nix           | 17 ++++++++++++++++-
 .../editors/vim/plugins/vim-plugin-names        |  4 +++-
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 835b73604809..10bb180a036a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7316,9 +7316,10 @@ final: prev: {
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
 
@@ -25560,6 +25561,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  windline-nvim = buildVimPlugin {
+    pname = "windline.nvim";
+    version = "1.1.0";
+    src = fetchFromGitHub {
+      owner = "windwp";
+      repo = "windline.nvim";
+      tag = "1.1.0";
+      hash = "sha256-UM79sfWhNygTbAoLT+xy7U9veJzjQOu8F56u+j93eG0=";
+    };
+    meta.homepage = "https://github.com/windwp/windline.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   windows-nvim = buildVimPlugin {
     pname = "windows.nvim";
     version = "0-unstable-2023-01-16";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 8d8cdbcf3156..5745d806319e 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -520,8 +520,8 @@ https://github.com/wenzel-hoffman/haskell-with-unicode.vim/,,
 https://github.com/travitch/hasksyn/,,
 https://github.com/StackInTheWild/headhunter.nvim/,,
 https://github.com/lukas-reineke/headlines.nvim/,,
-https://github.com/rebelot/heirline.nvim/,,
 https://github.com/Zeioth/heirline-components.nvim/,,
+https://github.com/rebelot/heirline.nvim/,,
 https://github.com/qvalentin/helm-ls.nvim/,,
 https://github.com/OXY2DEV/helpview.nvim/,,
 https://github.com/RaafatTurki/hex.nvim/,,
@@ -1823,6 +1823,8 @@ https://github.com/gelguy/wilder.nvim/,,
 https://github.com/SUSTech-data/wildfire.nvim/,,
 https://github.com/gcmt/wildfire.vim/,,
 https://github.com/fgheng/winbar.nvim/,,
+https://github.com/windwp/windline.nvim/,HEAD,
+https://github.com/windwp/windline.nvim/,,
 https://github.com/anuvyklack/windows.nvim/,,
 https://github.com/Exafunction/windsurf.vim/,,
 https://github.com/sindrets/winshift.nvim/,,
