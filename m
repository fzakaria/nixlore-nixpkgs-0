From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 11 Oct 2026 22:37:17 +0000
Message-ID: <572994.patch.cda50894e4f0@nixpkgs.nixlore.dev>
In-Reply-To: <572994@nixpkgs.nixlore.dev>
References: <572994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572994/commits/cda50894e4f0ea4e5e8a1dea89ea9dc26c19292b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..0c3e430ffeca 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -706,7 +706,8 @@
       ];
     "bitvis" =
       ps: with ps; [
-      ]; # missing inputs: bitvis-protobuf
+        bitvis-protobuf
+      ];
     "bizkaibus" =
       ps: with ps; [
         bizkaibus
@@ -8523,6 +8524,7 @@
     "bayesian"
     "besen"
     "binary_sensor"
+    "bitvis"
     "blackbird"
     "blebox"
     "blink"
