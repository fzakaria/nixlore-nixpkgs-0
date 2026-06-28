From: "Ellie Ford" <me@ellie.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direnv-nvim: init at 0-unstable-2026-06-28
Date: Sun, 28 Jun 2026 21:33:40 +0000
Message-ID: <536452.patch.f4d3320c44ca@nixpkgs.nixlore.dev>
In-Reply-To: <536452@nixpkgs.nixlore.dev>
References: <536452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536452/commits/f4d3320c44ca1c6d9072c6d6d58b01a55763afef
X-GitHub-Login: rv32ima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new Neovim plugin called [direnv.nvim](https://github.com/NotAShelf/direnv.nvim), which aims to improve direnv support for Neovim users, similar to direnv.vim.
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 3f970303d764..13943f0f3b3a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5291,6 +5291,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  direnv-nvim = buildVimPlugin {
+    pname = "direnv.nvim";
+    version = "0-unstable-2026-06-28";
+    src = fetchFromGitHub {
+      owner = "NotAShelf";
+      repo = "direnv.nvim";
+      rev = "9258f9f10c4c729d8296fce0e3ecb12543daad06";
+      hash = "sha256-b5PpmkYWaDGLNcu+36tRR5ycATHYBjs9WrV8/jfmooQ=";
+    };
+    meta.homepage = "https://github.com/NotAShelf/direnv.nvim/";
+    meta.license = lib.licenses.mpl20;
+    meta.hydraPlatforms = [ ];
+  };
+
   distant-nvim = buildVimPlugin {
     pname = "distant.nvim";
     version = "0.1.2-unstable-2024-10-17";
