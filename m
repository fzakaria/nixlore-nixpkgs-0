From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Wed, 14 Oct 2026 03:23:54 +0000
Message-ID: <573864.patch.3ea76f72302d@nixpkgs.nixlore.dev>
In-Reply-To: <573864@nixpkgs.nixlore.dev>
References: <573864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573864/commits/3ea76f72302d45d39c45aab25109ce714e093505
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..0dd613236de2 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7365,7 +7365,8 @@
       ];
     "threema" =
       ps: with ps; [
-      ]; # missing inputs: aiothreema
+        aiothreema
+      ];
     "threshold" =
       ps: with ps; [
       ];
@@ -9444,6 +9445,7 @@
     "thermopro"
     "thethingsnetwork"
     "thread"
+    "threema"
     "threshold"
     "tibber"
     "tile"
