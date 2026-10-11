From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: update component packages
Date: Sun, 11 Oct 2026 22:47:56 +0000
Message-ID: <572998.patch.5eb44c600022@nixpkgs.nixlore.dev>
In-Reply-To: <572998@nixpkgs.nixlore.dev>
References: <572998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572998/commits/5eb44c600022ae157ecea8bf8fcb3b55f5ae0d3f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..33edc784090a 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3005,7 +3005,8 @@
       ];
     "huisbaasje" =
       ps: with ps; [
-      ]; # missing inputs: energyflip-api-client
+        energyflip-api-client
+      ];
     "humidifier" =
       ps: with ps; [
       ];
@@ -8855,6 +8856,7 @@
     "huawei_lte"
     "hue"
     "hue_ble"
+    "huisbaasje"
     "humidifier"
     "humidity"
     "hunterdouglas_powerview"
