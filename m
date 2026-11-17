From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 04:43:13 +0000
Message-ID: <589321.patch.27c34be75977@nixpkgs.nixlore.dev>
In-Reply-To: <589321@nixpkgs.nixlore.dev>
References: <589321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589321/commits/27c34be7597713567cbb1fd09de4ba94a26a5ecd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..238721a8415a 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2735,7 +2735,8 @@
       ];
     "google_wifi" =
       ps: with ps; [
-      ]; # missing inputs: googlewifiapi
+        googlewifiapi
+      ];
     "govee_ble" =
       ps: with ps; [
         aioesphomeapi
@@ -9191,6 +9192,7 @@
     "google_tasks"
     "google_translate"
     "google_weather"
+    "google_wifi"
     "govee_ble"
     "govee_light_local"
     "gpsd"
