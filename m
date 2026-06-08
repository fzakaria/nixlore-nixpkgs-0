From: =?utf-8?q?Aleix_Bon=C3=A9?= <aleix.boneribo@bsc.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cmp-latex-symbols: fix override source
Date: Mon, 08 Jun 2026 09:32:49 +0000
Message-ID: <529451.patch.7934c294b16c@nixpkgs.nixlore.dev>
In-Reply-To: <529451@nixpkgs.nixlore.dev>
References: <529451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529451/commits/7934c294b16c6e4e76e86aa1c35598d02f47685b
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 93d5479dd182..42278849f698 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -722,7 +722,7 @@ assertNoAdditions {
     checkInputs = [ self.nvim-cmp ];
   };
 
-  cmp-latex-symbols = super.cmp-look.overrideAttrs {
+  cmp-latex-symbols = super.cmp-latex-symbols.overrideAttrs {
     checkInputs = [ self.nvim-cmp ];
   };
 
