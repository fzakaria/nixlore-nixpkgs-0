From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 18:55:05 +0000
Message-ID: <592214.patch.fdc04d28e56a@nixpkgs.nixlore.dev>
In-Reply-To: <592214@nixpkgs.nixlore.dev>
References: <592214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592214/commits/fdc04d28e56a10dc5186095ea01c3e5746414349
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae3fb74607fa..54c1ec83a1b0 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6583,7 +6583,8 @@
       ];
     "saj" =
       ps: with ps; [
-      ]; # missing inputs: aiosaj
+        aiosaj
+      ];
     "samsam" =
       ps: with ps; [
       ];
@@ -9762,6 +9763,7 @@
     "ruuvitag_ble"
     "rympro"
     "sabnzbd"
+    "saj"
     "samsung_exlink"
     "samsung_infrared"
     "samsungtv"
