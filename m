From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 03:46:42 +0000
Message-ID: <589300.patch.dfc7a6fb7077@nixpkgs.nixlore.dev>
In-Reply-To: <589300@nixpkgs.nixlore.dev>
References: <589300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589300/commits/dfc7a6fb7077f2f0cc186d51f82f9fe0ccff57f9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..68db737993a7 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -936,7 +936,8 @@
       ];
     "bosch_smart_camera" =
       ps: with ps; [
-      ]; # missing inputs: bosch-shc-camera-client
+        bosch-shc-camera-client
+      ];
     "brands" =
       ps: with ps; [
       ];
@@ -8938,6 +8939,7 @@
     "bond"
     "bosch_alarm"
     "bosch_shc"
+    "bosch_smart_camera"
     "brands"
     "braviatv"
     "bring"
