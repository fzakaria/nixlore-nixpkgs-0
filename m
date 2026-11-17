From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 04:53:17 +0000
Message-ID: <589325.patch.98a25aac9fae@nixpkgs.nixlore.dev>
In-Reply-To: <589325@nixpkgs.nixlore.dev>
References: <589325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589325/commits/98a25aac9fae473dbe55d6fcfc24386838cead7d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..f3232efed9f3 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2780,7 +2780,8 @@
       ];
     "grandstream_home" =
       ps: with ps; [
-      ]; # missing inputs: grandstream-home-api
+        grandstream-home-api
+      ];
     "graphite" =
       ps: with ps; [
       ];
@@ -9195,6 +9196,7 @@
     "govee_light_local"
     "gpsd"
     "gpslogger"
+    "grandstream_home"
     "graphite"
     "gree"
     "gree_infrared"
