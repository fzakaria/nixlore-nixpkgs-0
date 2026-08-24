From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nushellPlugins.net: mark broken
Date: Mon, 24 Aug 2026 09:38:22 +0000
Message-ID: <556007.patch.8dc89315a2f6@nixpkgs.nixlore.dev>
In-Reply-To: <556007@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007/commits/8dc89315a2f62fa3216ec5e6eb4dc5461c6a85e3
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/net/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/net/package.nix b/pkgs/by-name/nu/nushell/plugins/net/package.nix
index 6e8314d80937..890c6c0057d2 100644
--- a/pkgs/by-name/nu/nushell/plugins/net/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/net/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ happysalada ];
     mainProgram = "nu_plugin_net";
     # "Plugin `net` is compiled for nushell version 0.104.0, which is not
-    # compatible with version 0.105.1"
+    # compatible with version 0.115.1"
     broken = true;
   };
 })
