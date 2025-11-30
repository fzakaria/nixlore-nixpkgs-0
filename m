From: "Jia Jia" <35106942+mathjiajia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lean-nvim: remove nvim-lspconfig from dependencies
Date: Sun, 30 Nov 2025 16:22:36 +0000
Message-ID: <466612.patch.809d433fcfc1@nixpkgs.nixlore.dev>
In-Reply-To: <466612@nixpkgs.nixlore.dev>
References: <466612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466612/commits/809d433fcfc168362426098044d0144a3640030d
X-GitHub-Login: mathjiajia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 477947f3bf35..7500119d0a5e 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1641,7 +1641,6 @@ assertNoAdditions {
 
   lean-nvim = super.lean-nvim.overrideAttrs {
     dependencies = with self; [
-      nvim-lspconfig
       plenary-nvim
     ];
   };
