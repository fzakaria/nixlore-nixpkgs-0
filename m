From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] terracotta: clarify license
Date: Tue, 28 Oct 2025 16:53:34 +0000
Message-ID: <456495.patch.f003fc386152@nixpkgs.nixlore.dev>
In-Reply-To: <456495@nixpkgs.nixlore.dev>
References: <456495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456495/commits/f003fc38615204dd48e67e3e27eb911675de4dbe
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terracotta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index bd127bf16d98..367a85ccbb92 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Terracotta provides out-of-the-box multiplayer support for Minecraft";
     homepage = "https://github.com/burningtnt/Terracotta";
     changelog = "https://github.com/burningtnt/Terracotta/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "terracotta";
   };
