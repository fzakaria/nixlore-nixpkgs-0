From: "Alexander Wang" <alex@terrastruct.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.d2-vim: move repository to d2lang
Date: Sun, 02 Aug 2026 03:35:21 +0000
Message-ID: <548309.patch.db58556d0c45@nixpkgs.nixlore.dev>
In-Reply-To: <548309@nixpkgs.nixlore.dev>
References: <548309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548309/commits/db58556d0c4516f8670d529958c53ce017c1405d
X-GitHub-Login: alixander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the canonical plugin source and its generated derivation after the upstream GitHub organization transfer. The version, revision, source hash, license, and attribution remain unchanged.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/applications/editors/vim/plugins/generated.nix    | 4 ++--
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 419d84ee9c1d..a1bec261a466 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4439,12 +4439,12 @@ final: prev: {
     pname = "d2-vim";
     version = "0-unstable-2025-08-19";
     src = fetchFromGitHub {
-      owner = "terrastruct";
+      owner = "d2lang";
       repo = "d2-vim";
       rev = "cb3eb7fcb1a2d45c4304bf2e91077d787b724a39";
       hash = "sha256-HmDQfOIoSV93wqRe7O4FPuHEmAxwoP1+Ut+sKhB62jA=";
     };
-    meta.homepage = "https://github.com/terrastruct/d2-vim/";
+    meta.homepage = "https://github.com/d2lang/d2-vim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
     meta.hydraPlatforms = [ ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index c194fa1d0f2a..d76b0ecb4dae 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -315,7 +315,7 @@ https://github.com/ctrlpvim/ctrlp.vim/,,
 https://github.com/gbprod/cutlass.nvim/,,
 https://github.com/scottmckendry/cyberdream.nvim/,,
 https://github.com/ghillb/cybu.nvim/,,
-https://github.com/terrastruct/d2-vim/,,
+https://github.com/d2lang/d2-vim/,,
 https://github.com/JachymPutta/dailies.nvim/,,
 https://github.com/Koalhack/darcubox-nvim/,,
 https://github.com/ptdewey/darkearth-nvim/,,
