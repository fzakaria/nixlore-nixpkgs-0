From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 22 Nov 2026 23:43:02 +0000
Message-ID: <591909.patch.a3c432e9501b@nixpkgs.nixlore.dev>
In-Reply-To: <591909@nixpkgs.nixlore.dev>
References: <591909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591909/commits/a3c432e9501b39ddaaf275ed57876898757bb089
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..49cb994fd5e1 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3773,8 +3773,9 @@
         aiohasupervisor
         aiousbwatcher
         ifaddr
+        kaco-serial
         serialx
-      ]; # missing inputs: kaco-serial
+      ];
     "kaiser_nienhaus" =
       ps: with ps; [
       ];
@@ -9374,6 +9375,7 @@
     "justnimbus"
     "jvc_projector"
     "kaco_modbus"
+    "kaco_rs485"
     "kaleidescape"
     "karakeep"
     "keenetic_ndms2"
