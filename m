From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: add neovim team as owners of nvim-treesitter
Date: Wed, 06 May 2026 03:43:40 +0000
Message-ID: <517123.patch.8dc824f22d33@nixpkgs.nixlore.dev>
In-Reply-To: <517123@nixpkgs.nixlore.dev>
References: <517123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517123/commits/8dc824f22d33aca683e77054a1bbc897b0abb5c1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index cf158b7b9154..dbe5e829bb59 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -377,8 +377,8 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # VimPlugins
 /pkgs/applications/editors/vim/plugins         @NixOS/neovim
 ## nvim-treesitter
-/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix @figsoda
-/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter         @figsoda
+/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix @NixOS/neovim @figsoda
+/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter         @NixOS/neovim @figsoda
 
 # VsCode Extensions
 /pkgs/applications/editors/vscode/extensions
