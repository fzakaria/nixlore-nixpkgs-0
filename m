From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] home-assistant: update component packages
Date: Mon, 16 Nov 2026 14:53:29 +0000
Message-ID: <589054.patch.27c34be75977@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/27c34be7597713567cbb1fd09de4ba94a26a5ecd
X-GitHub-Login: isomarcte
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
