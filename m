From: "Saad Nadeem" <saadndm.sn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.canola-nvim: init at 0.1.0-1
Date: Thu, 02 Jul 2026 03:15:11 +0000
Message-ID: <537646.patch.1fa9124cb72b@nixpkgs.nixlore.dev>
In-Reply-To: <537646@nixpkgs.nixlore.dev>
References: <537646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537646/commits/1fa9124cb72bc67997f2c7325ca9192e8fac8dd5
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index 5bac2daba0b2..587d90a67433 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -9,6 +9,7 @@ let
 
   luarocksPackageNames = [
     # # keep-sorted start case=no
+    "canola-nvim"
     "fidget-nvim"
     "fzf-lua"
     "gitsigns-nvim"
