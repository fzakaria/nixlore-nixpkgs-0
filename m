From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 15 Nov 2026 22:23:40 +0000
Message-ID: <588779.patch.2cf280bb1698@nixpkgs.nixlore.dev>
In-Reply-To: <588779@nixpkgs.nixlore.dev>
References: <588779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588779/commits/2cf280bb16985c6951143286136e5598584039f9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index f4cbd751be3c..1cb06ba342fd 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -13,6 +13,7 @@
       ];
     "abrp" =
       ps: with ps; [
+        aioabrp
         aiohasupervisor
         aiousbwatcher
         bleak
@@ -38,7 +39,7 @@
         pyturbojpeg
         securetar
         serialx
-      ]; # missing inputs: aioabrp
+      ];
     "acaia" =
       ps: with ps; [
         aioacaia
@@ -8819,6 +8820,7 @@
   # components listed in tests/components for which all dependencies are packaged
   supportedComponentsWithTests = [
     "abode"
+    "abrp"
     "acaia"
     "accuweather"
     "acmeda"
