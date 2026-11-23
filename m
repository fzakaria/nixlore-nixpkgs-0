From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 21:54:03 +0000
Message-ID: <592291.patch.e44c97c3acf1@nixpkgs.nixlore.dev>
In-Reply-To: <592291@nixpkgs.nixlore.dev>
References: <592291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592291/commits/e44c97c3acf132136704c5ac29c6c281aae81fb8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae3fb74607fa..b89016d7ebae 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -8637,7 +8637,8 @@
       ];
     "xiaomi_weather" =
       ps: with ps; [
-      ]; # missing inputs: xiaomi-weather
+        xiaomi-weather
+      ];
     "xmpp" =
       ps: with ps; [
         emoji
@@ -10059,6 +10060,7 @@
     "xiaomi_aqara"
     "xiaomi_ble"
     "xiaomi_miio"
+    "xiaomi_weather"
     "xthings_cloud"
     "yale"
     "yale_smart_alarm"
