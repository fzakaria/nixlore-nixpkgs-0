From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 04:19:35 +0000
Message-ID: <589311.patch.58bbc3fe67a1@nixpkgs.nixlore.dev>
In-Reply-To: <589311@nixpkgs.nixlore.dev>
References: <589311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589311/commits/58bbc3fe67a184b002acaba6ab3f13ac6b1fba6c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..95b963bc8f43 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2316,12 +2316,13 @@
         home-assistant-intents
         ifaddr
         mutagen
+        pyflic-ble
         pymicro-vad
         pysmlight
         pyspeex-noise
         serialx
         zeroconf
-      ]; # missing inputs: pyflic-ble
+      ];
     "flipr" =
       ps: with ps; [
       ];
@@ -9121,6 +9122,7 @@
     "flexit"
     "flexit_bacnet"
     "flic"
+    "flic_button"
     "flipr"
     "flo"
     "flow_it"
