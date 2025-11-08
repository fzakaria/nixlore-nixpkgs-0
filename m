From: "Shubham Prasad Pednekar" <shubhampednekar1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Correct comment syntax in neovim.nix
Date: Sat, 08 Nov 2025 17:08:21 +0000
Message-ID: <459811.patch.064a8de25a01@nixpkgs.nixlore.dev>
In-Reply-To: <459811@nixpkgs.nixlore.dev>
References: <459811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459811/commits/064a8de25a01cdacd2843ce198dfe517e5611ad8
X-GitHub-Login: txtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix comment formatting in Neovim configuration.
---
 nixos/modules/programs/neovim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index ce549b14ef7a..8da1184c15e9 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -73,7 +73,7 @@ in
       example = lib.literalExpression ''
         {
           customRC = '''
-            " here your custom VimScript configuration goes!
+            -- here your custom VimScript configuration goes!
           ''';
           customLuaRC = '''
             -- here your custom Lua configuration goes!
