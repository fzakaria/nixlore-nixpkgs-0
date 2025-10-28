From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] terracotta: add changelog
Date: Tue, 28 Oct 2025 16:53:33 +0000
Message-ID: <456495.patch.a01ef94b53e7@nixpkgs.nixlore.dev>
In-Reply-To: <456495@nixpkgs.nixlore.dev>
References: <456495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456495/commits/a01ef94b53e78415797f13b2b64ef5722c68c1da
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terracotta/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index 4fc74ee015e3..bd127bf16d98 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -92,6 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Terracotta provides out-of-the-box multiplayer support for Minecraft";
     homepage = "https://github.com/burningtnt/Terracotta";
+    changelog = "https://github.com/burningtnt/Terracotta/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "terracotta";
