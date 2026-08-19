From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages: update licenses
Date: Wed, 19 Aug 2026 08:23:50 +0000
Message-ID: <554223.patch.db9c4510f2de@nixpkgs.nixlore.dev>
In-Reply-To: <554223@nixpkgs.nixlore.dev>
References: <554223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554223/commits/db9c4510f2de74c5bc4e15c4ac3b5ee63434adef
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 6385c6eb3e01..f8e32d0a274f 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -946,7 +946,7 @@ final: prev: {
       meta = {
         homepage = "https://github.com/NTBBloodbath/fallo";
         maintainers = with lib.maintainers; [ mrcjkb ];
-        license.fullName = "LGPL-2.0-only";
+        license = lib.licenses.lgpl2Only;
         description = "Modern and ergonomic error handling for Lua, inspired by Rust's Result.";
       };
     }
