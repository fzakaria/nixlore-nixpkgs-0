From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] home-assistant: update component packages
Date: Mon, 16 Nov 2026 14:53:15 +0000
Message-ID: <589054.patch.3444ec0d409e@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/3444ec0d409e39aedb04149787f36ed019112c2d
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..1080d4eb363f 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1769,7 +1769,8 @@
       ];
     "ecosmart" =
       ps: with ps; [
-      ]; # missing inputs: aioecosmart
+        aioecosmart
+      ];
     "ecospar" =
       ps: with ps; [
       ];
@@ -9049,6 +9050,7 @@
     "ecobee"
     "ecoforest"
     "econet"
+    "ecosmart"
     "ecovacs"
     "ecowitt"
     "edifier_infrared"
