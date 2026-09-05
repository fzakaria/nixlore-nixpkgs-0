From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 00:12:49 +0000
Message-ID: <560050.patch.6c1b954c859c@nixpkgs.nixlore.dev>
In-Reply-To: <560050@nixpkgs.nixlore.dev>
References: <560050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560050/commits/6c1b954c859cde08f9976bb74b514e4f9ed53929
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..35eac47bde69 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -662,6 +662,7 @@
         aioruuvigateway
         aioshelly
         aiousbwatcher
+        besen
         bleak
         bleak-esphome
         bleak-retry-connector
@@ -683,7 +684,7 @@
         pyspeex-noise
         serialx
         zeroconf
-      ]; # missing inputs: besen
+      ];
     "beverly" =
       ps: with ps; [
       ];
@@ -8420,6 +8421,7 @@
     "bang_olufsen"
     "battery"
     "bayesian"
+    "besen"
     "binary_sensor"
     "blackbird"
     "blebox"
