From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 10 May 2026 05:26:51 +0000
Message-ID: <518585.patch.0637936092ef@nixpkgs.nixlore.dev>
In-Reply-To: <518585@nixpkgs.nixlore.dev>
References: <518585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518585/commits/0637936092ef5a84345bbb6914696afa7d0d89f7
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 1d6ef8b616ab..7fe75ef84327 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1761,9 +1761,10 @@
         bluetooth-auto-recovery
         bluetooth-data-tools
         dbus-fast
+        eurotronic-cometblue-ha
         habluetooth
         serialx
-      ]; # missing inputs: eurotronic-cometblue-ha
+      ];
     "event" =
       ps: with ps; [
       ];
@@ -7687,6 +7688,7 @@
     "esphome"
     "essent"
     "eufylife_ble"
+    "eurotronic_cometblue"
     "event"
     "everlights"
     "evil_genius_labs"
