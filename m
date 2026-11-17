From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 04:34:48 +0000
Message-ID: <589318.patch.b3c5829e82ce@nixpkgs.nixlore.dev>
In-Reply-To: <589318@nixpkgs.nixlore.dev>
References: <589318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589318/commits/b3c5829e82ce0708dd561a6cbcf52983d6e4727d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..32452e4272dc 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2728,7 +2728,8 @@
       ];
     "google_travel_time" =
       ps: with ps; [
-      ]; # missing inputs: python-google-maps-routing-api
+        python-google-maps-routing-api
+      ];
     "google_weather" =
       ps: with ps; [
         python-google-weather-api
@@ -9190,6 +9191,7 @@
     "google_sheets"
     "google_tasks"
     "google_translate"
+    "google_travel_time"
     "google_weather"
     "govee_ble"
     "govee_light_local"
