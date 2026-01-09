From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.desktop_notifications: add darwin platforms
Date: Fri, 09 Jan 2026 05:54:53 +0000
Message-ID: <478305.patch.11f4e50e2dca@nixpkgs.nixlore.dev>
In-Reply-To: <478305@nixpkgs.nixlore.dev>
References: <478305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478305/commits/11f4e50e2dca0329d28441ff8a86f51fe52c1d59
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/nu/nushell-plugin-desktop_notifications/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
index 88d363befbd4..4aa5dc92b78b 100644
--- a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
+++ b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
@@ -26,6 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/FMotalleb/nu_plugin_desktop_notifications";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ timon ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
