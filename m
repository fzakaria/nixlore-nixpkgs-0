From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.canola-nvim: add saadndm as maintainer
Date: Tue, 21 Jul 2026 13:15:42 +0000
Message-ID: <544217.patch.92b39ca45311@nixpkgs.nixlore.dev>
In-Reply-To: <544217@nixpkgs.nixlore.dev>
References: <544217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544217/commits/92b39ca453117d5292b5980ca93915a93f6b74c2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index bc8f313b45e8..8c524b725fc9 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -375,6 +375,7 @@ final: prev: {
 
       meta = {
         homepage = "https://github.com/barrettruth/canola.nvim";
+        maintainers = with lib.maintainers; [ saadndm ];
         license = lib.licenses.mit;
         description = "a refined oil.nvim";
       };
