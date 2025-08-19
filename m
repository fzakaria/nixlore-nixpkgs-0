From: "m3l6h" <8094643+M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.demicolon-nvim: add m3l6h as maintainer
Date: Tue, 19 Aug 2025 18:43:43 +0000
Message-ID: <435065.patch.34b3f550840b@nixpkgs.nixlore.dev>
In-Reply-To: <435065@nixpkgs.nixlore.dev>
References: <435065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435065/commits/34b3f550840bd876395c9b7fce76ace0ae14bcad
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 07904e06871f..fa0b11598cfd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1011,6 +1011,11 @@ in
       nvim-treesitter
       nvim-treesitter-textobjects
     ];
+    meta = {
+      description = "Overloaded ; and , keys in Neovim";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ m3l6h ];
+    };
   };
 
   denops-vim = super.denops-vim.overrideAttrs {
