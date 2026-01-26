From: "Stefan Weigl-Bosker" <stefan@s00.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.leap-nvim: 0-unstable-2025-12-08 -> 0-unstable-2026-01-25
Date: Mon, 26 Jan 2026 15:18:04 +0000
Message-ID: <484048.patch.f96e97c1a14e@nixpkgs.nixlore.dev>
In-Reply-To: <484048@nixpkgs.nixlore.dev>
References: <484048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484048/commits/f96e97c1a14e8cc69a0eb70397cf7b33db5a968d
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 ++++++-------
 .../editors/vim/plugins/vim-plugin-names            |  2 +-
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5527eb25d13a..688e560b74d2 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7561,14 +7561,13 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "0-unstable-2025-12-08";
-    src = fetchFromGitHub {
-      owner = "ggandor";
-      repo = "leap.nvim";
-      rev = "f19d43590c4b6d31188ee1ea2954d2b7558a9e11";
-      hash = "sha256-u8G8aGqZ5ovUCV+yaaj+zy6emz9h59lVBhzsxEFcPhg=";
+    version = "0-unstable-2026-01-25";
+    src = fetchgit {
+      url = "https://codeberg.org/andyg/leap.nvim/";
+      rev = "572fbcfd2cca5f7b3e56b1ac1d720861f2a4db78";
+      hash = "sha256-k9Uj6VOGc+LWyec6yk7tiCg+gVHjBMifxg/G3nxzT6g=";
     };
-    meta.homepage = "https://github.com/ggandor/leap.nvim/";
+    meta.homepage = "https://codeberg.org/andyg/leap.nvim/";
     meta.hydraPlatforms = [ ];
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index c0b089d017be..2ab1f5451f91 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -580,7 +580,7 @@ https://github.com/swaits/lazyjj.nvim/,HEAD,
 https://github.com/Julian/lean.nvim/,,
 https://github.com/leanprover/lean.vim/,,
 https://github.com/ggandor/leap-ast.nvim/,HEAD,
-https://github.com/ggandor/leap.nvim/,HEAD,
+https://codeberg.org/andyg/leap.nvim/,HEAD,
 https://github.com/kawre/leetcode.nvim/,HEAD,
 https://github.com/mrjones2014/legendary.nvim/,HEAD,
 https://github.com/camspiers/lens.vim/,,
