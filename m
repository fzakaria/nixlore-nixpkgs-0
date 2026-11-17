From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 04:01:50 +0000
Message-ID: <589306.patch.644ef828d9aa@nixpkgs.nixlore.dev>
In-Reply-To: <589306@nixpkgs.nixlore.dev>
References: <589306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589306/commits/644ef828d9aaa899175d7b35e120de286395f3b6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..c8163e992c83 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1914,7 +1914,8 @@
       ];
     "engie_be" =
       ps: with ps; [
-      ]; # missing inputs: aioengiebelgium
+        aioengiebelgium
+      ];
     "enigma2" =
       ps: with ps; [
         openwebifpy
@@ -9076,6 +9077,7 @@
     "energy"
     "energyid"
     "energyzero"
+    "engie_be"
     "enigma2"
     "enocean"
     "enphase_envoy"
