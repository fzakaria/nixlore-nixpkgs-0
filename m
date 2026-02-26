From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: regenerate component packages
Date: Thu, 26 Feb 2026 01:07:18 +0000
Message-ID: <494205.patch.fefddf939cf8@nixpkgs.nixlore.dev>
In-Reply-To: <494205@nixpkgs.nixlore.dev>
References: <494205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494205/commits/fefddf939cf8c4bcab5809680252b3d4fa162f51
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Home Assistant component package mappings following the addition
of greenplanet-energy-api and other package changes.
---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 77249d624c72..b740f4aebd7a 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2260,7 +2260,8 @@
       ];
     "green_planet_energy" =
       ps: with ps; [
-      ]; # missing inputs: greenplanet-energy-api
+        greenplanet-energy-api
+      ];
     "greeneye_monitor" =
       ps: with ps; [
         greeneye-monitor
@@ -7498,6 +7499,7 @@
     "gpslogger"
     "graphite"
     "gree"
+    "green_planet_energy"
     "greeneye_monitor"
     "group"
     "growatt_server"
