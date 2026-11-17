From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 16:41:22 +0000
Message-ID: <589578.patch.ae298dcc1d8a@nixpkgs.nixlore.dev>
In-Reply-To: <589578@nixpkgs.nixlore.dev>
References: <589578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589578/commits/ae298dcc1d8ac4acb45b6487c44c18885da706c1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..56438574d137 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2367,7 +2367,8 @@
       ];
     "foreca" =
       ps: with ps; [
-      ]; # missing inputs: pyforeca
+        pyforeca
+      ];
     "forecast_solar" =
       ps: with ps; [
         forecast-solar
@@ -9131,6 +9132,7 @@
     "folder"
     "folder_watcher"
     "foobot"
+    "foreca"
     "forecast_solar"
     "forked_daapd"
     "foscam"
