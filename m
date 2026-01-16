From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins: remove buildNeovimPlugin arg when importing generated.nix
Date: Fri, 16 Jan 2026 16:35:22 +0000
Message-ID: <480746.patch.08cae76d75b5@nixpkgs.nixlore.dev>
In-Reply-To: <480746@nixpkgs.nixlore.dev>
References: <480746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480746/commits/08cae76d75b5bca93bd2b1f059bb79bb5e41a159
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 4937bb38f670..b2d7e051a8ad 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -45,7 +45,6 @@ let
 
   plugins = callPackage ./generated.nix {
     inherit buildVimPlugin;
-    inherit (neovimUtils) buildNeovimPlugin;
   };
 
   corePlugins = callPackage ./corePlugins.nix { };
