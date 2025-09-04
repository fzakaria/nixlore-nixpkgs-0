From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/asusd: Fix broken links to asusctl manual
Date: Thu, 04 Sep 2025 07:46:24 +0000
Message-ID: <440079.patch.da5e78b83534@nixpkgs.nixlore.dev>
In-Reply-To: <440079@nixpkgs.nixlore.dev>
References: <440079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440079/commits/da5e78b83534cdcaafe97e83dff5cd4a6a3d741b
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/asusd.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
index fccb0c04a5d7..d1f4f3f22a7e 100644
--- a/nixos/modules/services/hardware/asusd.nix
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -64,7 +64,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/anime.ron.
-            See <https://asus-linux.org/asusctl/#anime-control>.
+            See <https://asus-linux.org/manual/asusctl-manual/#anime-control>.
           '';
         };
 
@@ -73,7 +73,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/asusd.ron.
-            See <https://asus-linux.org/asusctl/>.
+            See <https://asus-linux.org/manual/asusctl-manual/>.
           '';
         };
 
@@ -82,7 +82,7 @@ in
           default = { };
           description = ''
             The content of /etc/asusd/aura_<name>.ron.
-            See <https://asus-linux.org/asusctl/#led-keyboard-control>.
+            See <https://asus-linux.org/manual/asusctl-manual/#led-keyboard-control>.
           '';
         };
 
@@ -91,7 +91,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/profile.ron.
-            See <https://asus-linux.org/asusctl/#profiles>.
+            See <https://asus-linux.org/manual/asusctl-manual/#profiles>.
           '';
         };
 
@@ -100,7 +100,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/fan_curves.ron.
-            See <https://asus-linux.org/asusctl/#fan-curves>.
+            See <https://asus-linux.org/manual/asusctl-manual/#fan-curves>.
           '';
         };
 
@@ -109,7 +109,7 @@ in
           default = null;
           description = ''
             The content of /etc/asusd/asusd-user-ledmodes.ron.
-            See <https://asus-linux.org/asusctl/#led-keyboard-control>.
+            See <https://asus-linux.org/manual/asusctl-manual/#led-keyboard-control>.
           '';
         };
       };
