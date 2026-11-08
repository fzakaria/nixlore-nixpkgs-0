From: =?utf-8?q?Eralp_=C3=87elebi?= <eralp.celebi@jwdoma.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.embers-nvim: init at 0-unstable-2026-11-08
Date: Sun, 08 Nov 2026 18:11:30 +0000
Message-ID: <585030.patch.507b464f9942@nixpkgs.nixlore.dev>
In-Reply-To: <585030@nixpkgs.nixlore.dev>
References: <585030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585030/commits/507b464f99426d9d108ec6d047e3de9deb481a46
X-GitHub-Login: EralpCelebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-5-5)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 16721c2a799b..500582255df3 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5769,6 +5769,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  embers-nvim = buildVimPlugin {
+    pname = "embers.nvim";
+    version = "0-unstable-2026-11-08";
+    src = fetchFromGitHub {
+      owner = "EralpCelebi";
+      repo = "embers.nvim";
+      rev = "89f82989f337f0a1e6be5512fc22c9b8a02b324b";
+      hash = "sha256-nEwoYzDF65QCJ3O4ewxS2DpYauXa7pxt+p85eaUzHOM=";
+    };
+    meta.homepage = "https://github.com/EralpCelebi/embers.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   emmet-vim = buildVimPlugin {
     pname = "emmet-vim";
     version = "0-unstable-2026-03-24";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index c8e7efd0cb1b..619b21eeb631 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -410,6 +410,7 @@ https://github.com/elixir-tools/elixir-tools.nvim/,,
 https://github.com/elmcast/elm-vim/,,
 https://github.com/dmix/elvish.vim/,,
 https://github.com/embark-theme/vim/,,embark-vim
+https://github.com/EralpCelebi/embers.nvim/,,
 https://github.com/mattn/emmet-vim/,,
 https://github.com/vim-scripts/emodeline/,,
 https://github.com/ovk/endec.nvim/,,
