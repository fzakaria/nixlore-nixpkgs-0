From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jupynium-nvim: init at 0.2.7
Date: Wed, 05 Aug 2026 14:37:39 +0000
Message-ID: <549552.patch.1e42553cb810@nixpkgs.nixlore.dev>
In-Reply-To: <549552@nixpkgs.nixlore.dev>
References: <549552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549552/commits/1e42553cb8105ecd43a90cbc3dc87a53e0019489
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kiyoon/jupynium.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 325879d09f3b..f28c93e27d0e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8331,6 +8331,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  jupynium-nvim = buildVimPlugin {
+    pname = "jupynium.nvim";
+    version = "0.2.7";
+    src = fetchFromGitHub {
+      owner = "kiyoon";
+      repo = "jupynium.nvim";
+      tag = "v0.2.7";
+      hash = "sha256-YLM1XaWeUx4twqaIDDxASP94CYIEf3iT78zmexzRZos=";
+    };
+    meta.homepage = "https://github.com/kiyoon/jupynium.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   jupytext-nvim = buildVimPlugin {
     pname = "jupytext.nvim";
     version = "0-unstable-2024-04-05";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index b3f1e18acce3..716b2255d54d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -593,6 +593,7 @@ https://git.myzel394.app/Myzel394/jsonfly.nvim,,
 https://github.com/yannvanhalewyn/jujutsu.nvim/,,
 https://github.com/julelang/jule.nvim/,,
 https://github.com/JuliaEditorSupport/julia-vim/,,
+https://github.com/kiyoon/jupynium.nvim/,,
 https://github.com/GCBallesteros/jupytext.nvim/,,
 https://github.com/nxuv/just.nvim/,,
 https://github.com/thesimonho/kanagawa-paper.nvim/,,
