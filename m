From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nushellPlugins.dbus: update broken comment
Date: Mon, 24 Aug 2026 09:38:26 +0000
Message-ID: <556007.patch.422bd5f9a919@nixpkgs.nixlore.dev>
In-Reply-To: <556007@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007/commits/422bd5f9a9197713b27d5b078906b7a161fd2a61
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/dbus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/dbus/package.nix b/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
index d989b61def66..16acc15008d9 100644
--- a/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/dbus/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ aftix ];
     platforms = lib.platforms.linux;
     # "Plugin `dbus` is compiled for nushell version 0.101.0, which is not
-    # compatible with version 0.105.1"
+    # compatible with version 0.115.1"
     broken = true;
   };
 })
