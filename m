From: "Rahul Kochar" <rkochar9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.mistral-codestral-nvim: init at 1.1.0
Date: Thu, 12 Nov 2026 08:43:24 +0000
Message-ID: <587065.patch.cb9cce8d8aa8@nixpkgs.nixlore.dev>
In-Reply-To: <587065@nixpkgs.nixlore.dev>
References: <587065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587065/commits/cb9cce8d8aa832d2069918f8eec6fc826f16409d
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jrollin/mistral-codestral.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c464b30e099b..5618ee122a33 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10742,6 +10742,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  mistral-codestral-nvim = buildVimPlugin {
+    pname = "mistral-codestral.nvim";
+    version = "1.1.0";
+    src = fetchFromGitHub {
+      owner = "jrollin";
+      repo = "mistral-codestral.nvim";
+      tag = "v1.1.0";
+      hash = "sha256-Pp+cG8CULPWLDRfHMD9kwLHbJzLTVECsYD/dRwkU6yc=";
+    };
+    meta.homepage = "https://github.com/jrollin/mistral-codestral.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   mkdir-nvim = buildVimPlugin {
     pname = "mkdir.nvim";
     version = "0-unstable-2022-07-23";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 619b21eeb631..37de22d8206f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -765,6 +765,7 @@ https://github.com/nvim-mini/mini.trailspace/,,
 https://github.com/nvim-mini/mini.visits/,,
 https://github.com/wfxr/minimap.vim/,,
 https://github.com/milanglacier/minuet-ai.nvim/,,
+https://github.com/jrollin/mistral-codestral.nvim/,,
 https://github.com/jghauser/mkdir.nvim/,,
 https://github.com/jakewvincent/mkdnflow.nvim/,,
 https://github.com/SidOfc/mkdx/,,
