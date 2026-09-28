From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] girara: add mithicspirit as maintainer
Date: Mon, 28 Sep 2026 22:58:32 +0000
Message-ID: <568046.patch.c2f26d8a6dbb@nixpkgs.nixlore.dev>
In-Reply-To: <568046@nixpkgs.nixlore.dev>
References: <568046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568046/commits/c2f26d8a6dbbdf9ce382d129ec850f1f7271f59f
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/girara/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
index 35c54d28a4c2..9763bfef51c5 100644
--- a/pkgs/by-name/gi/girara/package.nix
+++ b/pkgs/by-name/gi/girara/package.nix
@@ -88,6 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.zlib;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mithicspirit ];
   };
 })
