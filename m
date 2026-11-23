From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 21:40:59 +0000
Message-ID: <592283.patch.5e41497e652c@nixpkgs.nixlore.dev>
In-Reply-To: <592283@nixpkgs.nixlore.dev>
References: <592283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592283/commits/5e41497e652c27cdb0a7e4443e330c47a3e7a362
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae3fb74607fa..c7b1b6e7cf01 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7136,7 +7136,8 @@
       ];
     "solyx_energy_cloud" =
       ps: with ps; [
-      ]; # missing inputs: solyx-energy-api-client
+        solyx-energy-api-client
+      ];
     "soma" =
       ps: with ps; [
         pysoma
@@ -9832,6 +9833,7 @@
     "solarlog"
     "solarman"
     "solax"
+    "solyx_energy_cloud"
     "soma"
     "somfy_mylink"
     "sonarr"
