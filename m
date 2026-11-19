From: "Shiroki Satsuki" <me@shirok1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: update component packages
Date: Thu, 19 Nov 2026 08:36:10 +0000
Message-ID: <590280.patch.979afc985c81@nixpkgs.nixlore.dev>
In-Reply-To: <590280@nixpkgs.nixlore.dev>
References: <590280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590280/commits/979afc985c814f803a0528b5ec88089d6f83829b
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 33440a7a9ad3..655304c44d55 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -8627,7 +8627,8 @@
       ];
     "xiaomi_weather" =
       ps: with ps; [
-      ]; # missing inputs: xiaomi-weather
+        xiaomi-weather
+      ];
     "xmpp" =
       ps: with ps; [
         emoji
@@ -10039,6 +10040,7 @@
     "xiaomi_aqara"
     "xiaomi_ble"
     "xiaomi_miio"
+    "xiaomi_weather"
     "xthings_cloud"
     "yale"
     "yale_smart_alarm"
