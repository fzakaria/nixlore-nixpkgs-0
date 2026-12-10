From: "LucasClarke" <125113849+lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/applications/editors/vim/plugins/overrides.nix
Date: Thu, 10 Dec 2026 19:36:52 +0000
Message-ID: <600468.patch.128dc77d6ed0@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/128dc77d6ed048415046f7131cf3d1e25c0e5a82
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193652.11IAtKs0jpLoBArkj2U3iHdsH96vEWrd7EREJhNeDt8@z>

Co-authored-by: Perchun Pak <github@perchun.it>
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
