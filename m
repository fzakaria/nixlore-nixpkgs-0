From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Wed, 14 Oct 2026 03:54:38 +0000
Message-ID: <573873.patch.54603570558d@nixpkgs.nixlore.dev>
In-Reply-To: <573873@nixpkgs.nixlore.dev>
References: <573873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573873/commits/54603570558d57ba89ccaa2a1c3a978cfc02d5e5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..e40550af4bf7 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -8409,7 +8409,8 @@
       ];
     "zonneplan" =
       ps: with ps; [
-      ]; # missing inputs: pyzonneplan
+        pyzonneplan
+      ];
     "zwave_js" =
       ps: with ps; [
         aiohasupervisor
@@ -9608,6 +9609,7 @@
     "zodiac"
     "zone"
     "zoneminder"
+    "zonneplan"
     "zwave_js"
     "zwave_me"
   ];
