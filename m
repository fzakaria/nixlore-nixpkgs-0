From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 22 Nov 2026 23:26:17 +0000
Message-ID: <591902.patch.5c29fccde1aa@nixpkgs.nixlore.dev>
In-Reply-To: <591902@nixpkgs.nixlore.dev>
References: <591902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591902/commits/5c29fccde1aa45c5413aa497fdbfdb79a7cfcb6a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..6c30ddf36f96 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3283,7 +3283,8 @@
       ];
     "hydroquebec_peak" =
       ps: with ps; [
-      ]; # missing inputs: hydropeak-opendata
+        hydropeak-opendata
+      ];
     "hyperion" =
       ps: with ps; [
         hyperion-py
@@ -9308,6 +9309,7 @@
     "huum"
     "hvv_departures"
     "hydrawise"
+    "hydroquebec_peak"
     "hyperion"
     "hypontech"
     "iaqualink"
