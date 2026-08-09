From: "Jakob Beckmann" <f4z3r-github@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.yankcraft-nvim: init at 0.1.0
Date: Sun, 09 Aug 2026 15:44:58 +0000
Message-ID: <550834.patch.d82d2db131e8@nixpkgs.nixlore.dev>
In-Reply-To: <550834@nixpkgs.nixlore.dev>
References: <550834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550834/commits/d82d2db131e80811c6cf98074bbe64acd9a24cc6
X-GitHub-Login: f4z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/f4z3r/yankcraft.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d239694ce9ca..ba6cbeaa6604 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -26008,6 +26008,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  yankcraft-nvim = buildVimPlugin {
+    pname = "yankcraft.nvim";
+    version = "0.1.0";
+    src = fetchFromGitHub {
+      owner = "f4z3r";
+      repo = "yankcraft.nvim";
+      tag = "v0.1.0";
+      hash = "sha256-Cs69n6FSczrt6W4eigW6jYZJAQgMN5DxHUUDT2QJQ7A=";
+    };
+    meta.homepage = "https://github.com/f4z3r/yankcraft.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   yanky-nvim = buildVimPlugin {
     pname = "yanky.nvim";
     version = "2.0.0-unstable-2026-07-22";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index f784797d58d2..2272394c8bbe 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1855,6 +1855,7 @@ https://github.com/y9san9/y9nika.nvim/,,
 https://github.com/someone-stole-my-name/yaml-companion.nvim/,,
 https://github.com/cwrau/yaml-schema-detect.nvim/,,
 https://github.com/ywpkwon/yank-path.nvim/,,
+https://github.com/f4z3r/yankcraft.nvim/,,
 https://github.com/gbprod/yanky.nvim/,,
 https://github.com/HerringtonDarkholme/yats.vim/,,
 https://github.com/mikavilpas/yazi.nvim/,,
