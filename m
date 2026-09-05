From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 02:34:46 +0000
Message-ID: <560090.patch.cc765d43c8ae@nixpkgs.nixlore.dev>
In-Reply-To: <560090@nixpkgs.nixlore.dev>
References: <560090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560090/commits/cc765d43c8aee2a7864da38bb19f72fe2470a977
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..334199d49135 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3921,7 +3921,8 @@
       ];
     "librenms" =
       ps: with ps; [
-      ]; # missing inputs: aiolibrenms
+        aiolibrenms
+      ];
     "lichess" =
       ps: with ps; [
         aiolichess
@@ -8855,6 +8856,7 @@
     "lg_thinq"
     "lg_tv_rs232"
     "libre_hardware_monitor"
+    "librenms"
     "lichess"
     "lidarr"
     "liebherr"
