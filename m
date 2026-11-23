From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 05:19:32 +0000
Message-ID: <591970.patch.2500ef87a6ac@nixpkgs.nixlore.dev>
In-Reply-To: <591970@nixpkgs.nixlore.dev>
References: <591970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591970/commits/2500ef87a6acf0fb335e7064fe39609e10cdd2b5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..9ff959391a5f 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4448,8 +4448,9 @@
         aiohasupervisor
         aiousbwatcher
         ifaddr
+        marantz-rs232
         serialx
-      ]; # missing inputs: marantz-rs232
+      ];
     "marketplace" =
       ps: with ps; [
         aiogithubapi
@@ -9457,6 +9458,7 @@
     "manual_mqtt"
     "map_tiles"
     "marantz_infrared"
+    "marantz_rs232"
     "marketplace"
     "marytts"
     "mastodon"
