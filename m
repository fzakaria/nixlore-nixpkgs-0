From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 22 Nov 2026 23:55:26 +0000
Message-ID: <591912.patch.6c235623d54b@nixpkgs.nixlore.dev>
In-Reply-To: <591912@nixpkgs.nixlore.dev>
References: <591912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591912/commits/6c235623d54bb19a5d37be2dc1020c8914c11cf7
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..faa189bd5c19 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4192,7 +4192,8 @@
       ];
     "libresync" =
       ps: with ps; [
-      ]; # missing inputs: aiolibresync
+        aiolibresync
+      ];
     "lichess" =
       ps: with ps; [
         aiolichess
@@ -9415,6 +9416,7 @@
     "lg_tv_rs232"
     "libre_hardware_monitor"
     "librenms"
+    "libresync"
     "lichess"
     "lidarr"
     "liebherr"
