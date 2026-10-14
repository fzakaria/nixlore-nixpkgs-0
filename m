From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Wed, 14 Oct 2026 03:44:04 +0000
Message-ID: <573869.patch.d83a7bfa2e12@nixpkgs.nixlore.dev>
In-Reply-To: <573869@nixpkgs.nixlore.dev>
References: <573869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573869/commits/d83a7bfa2e1223235fab2baae532084270e20f66
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..ae639f78cc9e 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -8069,7 +8069,8 @@
       ];
     "willow" =
       ps: with ps; [
-      ]; # missing inputs: pywillow
+        pywillow
+      ];
     "window" =
       ps: with ps; [
       ];
@@ -9565,6 +9566,7 @@
     "wiffi"
     "wiim"
     "wilight"
+    "willow"
     "window"
     "wirelesstag"
     "withings"
