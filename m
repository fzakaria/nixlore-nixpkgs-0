From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] vimPlugins.model-nvim: init at 0-unstable-2025-07-15
Date: Tue, 30 Dec 2025 00:33:25 +0000
Message-ID: <475186.patch.787efe56ffbd@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/787efe56ffbdb8363b0e83039490f9349feda291
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gsuuon/model.nvim
---
 .../editors/vim/plugins/generated.nix             | 15 ++++++++++++++-
 .../editors/vim/plugins/vim-plugin-names          |  1 +
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7a366a6f796a..b9dc25a9b3fd 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -947,7 +947,7 @@ final: prev: {
 
   artio-nvim = buildVimPlugin {
     pname = "artio.nvim";
-    version = "2025-12-28";
+    version = "0-unstable-2025-12-28";
     src = fetchFromGitHub {
       owner = "comfysage";
       repo = "artio.nvim";
@@ -9174,6 +9174,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  model-nvim = buildVimPlugin {
+    pname = "model.nvim";
+    version = "0-unstable-2025-07-15";
+    src = fetchFromGitHub {
+      owner = "gsuuon";
+      repo = "model.nvim";
+      rev = "c4653e9a9431c2629725b919e37eac83d0dbb6aa";
+      hash = "sha256-gz97C8/tlU4SDKLaQ5Lv2NbQP8zQRsNxiIQWHoHHDJY=";
+    };
+    meta.homepage = "https://github.com/gsuuon/model.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   modicator-nvim = buildVimPlugin {
     pname = "modicator.nvim";
     version = "0-unstable-2025-10-24";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index fb3f9ae61c8f..95693f04c679 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -704,6 +704,7 @@ https://github.com/milanglacier/minuet-ai.nvim/,HEAD,
 https://github.com/jghauser/mkdir.nvim/,main,
 https://github.com/jakewvincent/mkdnflow.nvim/,HEAD,
 https://github.com/SidOfc/mkdx/,,
+https://github.com/gsuuon/model.nvim/,HEAD,
 https://github.com/mawkler/modicator.nvim/,HEAD,
 https://github.com/miikanissi/modus-themes.nvim/,HEAD,
 https://github.com/tomasr/molokai/,,
