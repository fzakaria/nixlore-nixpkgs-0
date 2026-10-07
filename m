From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.plant: fix license
Date: Wed, 07 Oct 2026 08:11:10 +0000
Message-ID: <571213.patch.a1589501023a@nixpkgs.nixlore.dev>
In-Reply-To: <571213@nixpkgs.nixlore.dev>
References: <571213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571213/commits/a1589501023aed1d9c484393d39d91b8c80250f3
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/servers/home-assistant/custom-components/plant/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/plant/package.nix b/pkgs/servers/home-assistant/custom-components/plant/package.nix
index d5b3cead4e01..a5eb9e193d5a 100644
--- a/pkgs/servers/home-assistant/custom-components/plant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/plant/package.nix
@@ -35,6 +35,6 @@ buildHomeAssistantComponent rec {
     homepage = "https://github.com/Olen/homeassistant-plant";
     changelog = "https://github.com/Olen/homeassistant-plant/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
   };
 }
