From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.neorg-interim-ls: add package
Date: Wed, 10 Dec 2025 23:55:39 +0000
Message-ID: <469749.patch.847e6a42a199@nixpkgs.nixlore.dev>
In-Reply-To: <469749@nixpkgs.nixlore.dev>
References: <469749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469749/commits/847e6a42a1991b14635919377e3a46425c2d7d7f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index a98d88731992..d23da3fe133b 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -26,6 +26,7 @@ let
     "middleclass"
     "mini-test"
     "neorg"
+    "neorg-interim-ls"
     "neotest"
     "nui-nvim"
     "nvim-cmp"
