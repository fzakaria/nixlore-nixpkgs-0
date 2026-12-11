From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.tests.components.bluetooth: add switchbot dependencies
Date: Fri, 11 Dec 2026 04:24:58 +0000
Message-ID: <600620.patch.e2a2b9c922f9@nixpkgs.nixlore.dev>
In-Reply-To: <600620@nixpkgs.nixlore.dev>
References: <600620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600620/commits/e2a2b9c922f9c239b35bcce12a96d24c27ab2838
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index a052d09bbe44..3078d8e41edf 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -22,7 +22,7 @@ let
     automation = getComponentDeps "frontend" ++ getComponentDeps "mobile_app";
     axis = getComponentDeps "deconz";
     backup = getComponentDeps "homeassistant_hardware";
-    bluetooth = [
+    bluetooth = getComponentDeps "switchbot" ++ [
       sensor-state-data
     ];
     braviatv = getComponentDeps "ssdp";
