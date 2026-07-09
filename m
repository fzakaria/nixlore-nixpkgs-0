From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Thu, 09 Jul 2026 14:19:13 +0000
Message-ID: <540005.patch.d805b1a21a89@nixpkgs.nixlore.dev>
In-Reply-To: <540005@nixpkgs.nixlore.dev>
References: <540005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540005/commits/d805b1a21a89460633630dad639aefbbe39f1ca6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index d4ce6e271a27..faa30054e360 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1009,6 +1009,7 @@
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
+        chefiq-ble
         dbus-fast
         esphome-dashboard-api
         ha-ffmpeg
@@ -1021,7 +1022,7 @@
         pyspeex-noise
         serialx
         zeroconf
-      ]; # missing inputs: chefiq-ble
+      ];
     "chess_com" =
       ps: with ps; [
         chess-com-api
@@ -7916,6 +7917,7 @@
     "centriconnect"
     "cert_expiry"
     "chacon_dio"
+    "chef_iq"
     "chess_com"
     "cielo_home"
     "citybikes"
