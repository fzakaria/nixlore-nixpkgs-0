From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Wed, 14 Oct 2026 02:57:27 +0000
Message-ID: <573855.patch.b4ab835dd0b2@nixpkgs.nixlore.dev>
In-Reply-To: <573855@nixpkgs.nixlore.dev>
References: <573855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573855/commits/b4ab835dd0b2d8152c8015ee6feb504c2b215056
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..7ad207099ee8 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7237,6 +7237,7 @@
       ps: with ps; [
         aioesphomeapi
         aiohasupervisor
+        aiopowerwall
         aioruuvigateway
         aioshelly
         aiousbwatcher
@@ -7263,7 +7264,7 @@
         tesla-fleet-api
         teslemetry-stream
         zeroconf
-      ]; # missing inputs: aiopowerwall
+      ];
     "tessie" =
       ps: with ps; [
         tesla-fleet-api
@@ -9438,6 +9439,7 @@
     "template"
     "tesla_fleet"
     "tesla_wall_connector"
+    "teslemetry"
     "tessie"
     "text"
     "thermobeacon"
