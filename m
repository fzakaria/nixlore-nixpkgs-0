From: "LucasClarke" <125113849+lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vimPlugins.nvim-dap-repl-highlights: remove unused overrideAttrs argument
Date: Thu, 10 Dec 2026 19:36:52 +0000
Message-ID: <600468.patch.d779229c5e94@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/d779229c5e94422d6e5d3903fd7c61754230ead7
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e3879e22d6f8..37e9b6830d24 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3347,7 +3347,7 @@ assertNoAdditions {
     };
   });
 
-  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs (old: {
+  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs {
     dependencies = with self; [
       nvim-dap
       nvim-treesitter
