From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 11 Oct 2026 23:11:47 +0000
Message-ID: <573004.patch.6e403a417e3c@nixpkgs.nixlore.dev>
In-Reply-To: <573004@nixpkgs.nixlore.dev>
References: <573004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573004/commits/6e403a417e3c83681426ecb04d7182a38da30150
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 5729ec104a3b..f3d175ec7965 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3387,7 +3387,8 @@
       ];
     "ipp" =
       ps: with ps; [
-      ]; # missing inputs: aioipp
+        aioipp
+      ];
     "iqvia" =
       ps: with ps; [
         numpy
@@ -8908,6 +8909,7 @@
     "iotawatt"
     "iotty"
     "ipma"
+    "ipp"
     "iqvia"
     "irm_kmi"
     "iron_os"
