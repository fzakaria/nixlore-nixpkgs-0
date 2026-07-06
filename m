From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] luaPackages.neotest-nix: add missing maintainer
Date: Mon, 06 Jul 2026 18:41:05 +0000
Message-ID: <539037.patch.c168aba93417@nixpkgs.nixlore.dev>
In-Reply-To: <539037@nixpkgs.nixlore.dev>
References: <539037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539037/commits/c168aba93417a10bf430a410302070849fc49846
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing maintainer metadata for the generated package.
---
 pkgs/development/lua-modules/generated-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index e9dfe1dfe9f2..1e80c814a03e 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4935,6 +4935,7 @@ final: prev: {
 
       meta = {
         homepage = "https://github.com/khaneliman/neotest-nix";
+        maintainers = with lib.maintainers; [ khaneliman ];
         license = lib.licenses.mit;
         description = "A Neotest adapter for Nix flakes.";
       };
