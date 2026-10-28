From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flower-card: update license
Date: Wed, 28 Oct 2026 13:22:30 +0000
Message-ID: <580054.patch.9b557b060371@nixpkgs.nixlore.dev>
In-Reply-To: <580054@nixpkgs.nixlore.dev>
References: <580054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580054/commits/9b557b060371980e1d76343dfa4abc1bfcdb7b8b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://redirect.github.com/Olen/lovelace-flower-card/pull/352
---
 .../custom-lovelace-modules/flower-card/package.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
index ba59b51a4563..8e8dbda8c549 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
@@ -30,7 +30,7 @@ buildNpmPackage (finalAttrs: {
     description = "Lovelace Flower Card to match the custom plant integration";
     homepage = "https://github.com/Olen/lovelace-flower-card";
     changelog = "https://github.com/Olen/lovelace-flower-card/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
     platforms = lib.platforms.all;
   };
