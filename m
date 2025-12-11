From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.hurl-nvim: install grammar
Date: Thu, 11 Dec 2025 14:48:26 +0000
Message-ID: <469912.patch.7ff339946917@nixpkgs.nixlore.dev>
In-Reply-To: <469912@nixpkgs.nixlore.dev>
References: <469912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469912/commits/7ff33994691787ef1144298d20cd9d2da6f31347
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the readme advises to install grammar from nvim-treesitter


Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 41f9224f2f93..31ebb0ed001c 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1482,6 +1482,7 @@ assertNoAdditions {
     dependencies = with self; [
       nui-nvim
       nvim-treesitter
+      nvim-treesitter-parsers.hurl
       plenary-nvim
     ];
 
