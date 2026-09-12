From: "k2angel" <90847045+k2angel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fcitx-nvim: init at 0-unstable-2026-08-28
Date: Sat, 12 Sep 2026 05:06:24 +0000
Message-ID: <562471.patch.58cbd5728492@nixpkgs.nixlore.dev>
In-Reply-To: <562471@nixpkgs.nixlore.dev>
References: <562471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562471/commits/58cbd5728492a2b7ea17fafc5e0e6b0a83a9046c
X-GitHub-Login: k2angel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/h-hg/fcitx.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5647e5117a5e..0245450266fc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5923,6 +5923,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  fcitx-nvim = buildVimPlugin {
+    pname = "fcitx.nvim";
+    version = "0-unstable-2026-08-28";
+    src = fetchFromGitHub {
+      owner = "h-hg";
+      repo = "fcitx.nvim";
+      rev = "72cf374c6011a7f2e0bc5f896adba4e62700e41c";
+      hash = "sha256-nv38gSq6X7Q0aPdAknGjwfh8Bn+AxTpgUYK9kNyKfM8=";
+    };
+    meta.homepage = "https://github.com/h-hg/fcitx.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   fcitx-vim = buildVimPlugin {
     pname = "fcitx.vim";
     version = "1.2.6-unstable-2025-12-28";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4ef12cead322..02bd1225736c 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -421,6 +421,7 @@ https://github.com/Chaitanyabsprip/fastaction.nvim/,,
 https://github.com/pteroctopus/faster.nvim/,,
 https://github.com/konfekt/fastfold/,,
 https://github.com/madskjeldgaard/faust-nvim/,,
+https://github.com/h-hg/fcitx.nvim/,,
 https://github.com/lilydjwg/fcitx.vim/,fcitx5,
 https://github.com/micampe/fennel.vim/,,
 https://github.com/wincent/ferret/,,
