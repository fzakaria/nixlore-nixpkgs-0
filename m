From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: add figsoda as an owner of nvim-treesitter
Date: Sun, 19 Apr 2026 02:52:12 +0000
Message-ID: <511295.patch.63ca6ee74c74@nixpkgs.nixlore.dev>
In-Reply-To: <511295@nixpkgs.nixlore.dev>
References: <511295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511295/commits/63ca6ee74c743933a9cab1c6e053e6de0ed8c62e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index b8fc4ecf920c..027559c13299 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -376,6 +376,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 
 # VimPlugins
 /pkgs/applications/editors/vim/plugins         @NixOS/neovim
+## nvim-treesitter
+/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix @figsoda
+/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter         @figsoda
 
 # VsCode Extensions
 /pkgs/applications/editors/vscode/extensions
