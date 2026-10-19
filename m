From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.mega-cmdparse: init at 1.2.1-1
Date: Mon, 19 Oct 2026 19:54:50 +0000
Message-ID: <576091.patch.1899f8db984e@nixpkgs.nixlore.dev>
In-Reply-To: <576091@nixpkgs.nixlore.dev>
References: <576091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576091/commits/1899f8db984efa2b540187160a94a597451220ca
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the existing Lua package as a Neovim plugin.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index a3a2df6d0314..14364e3b27f5 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -25,6 +25,7 @@ let
     "lze"
     "lzextras"
     "lzn-auto-require"
+    "mega-cmdparse"
     "mega-logging"
     "middleclass"
     "mini-test"
