From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mqtt-vacuum-camera: 2026.10.0 -> 2026.11.0
Date: Thu, 19 Nov 2026 18:04:16 +0000
Message-ID: <590540.patch.30f4a878c05a@nixpkgs.nixlore.dev>
In-Reply-To: <590540@nixpkgs.nixlore.dev>
References: <590540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590540/commits/30f4a878c05ae679d886a9b5c05af832f3f7c498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sca075/mqtt_vacuum_camera/releases/tag/2026.11.0
---
 .../custom-components/mqtt-vacuum-camera/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix b/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
index a3fe906d3ec4..1dd99aef86a7 100644
--- a/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "sca075";
   domain = "mqtt_vacuum_camera";
-  version = "2026.10.0";
+  version = "2026.11.0";
 
   src = fetchFromGitHub {
     owner = "sca075";
     repo = "mqtt_vacuum_camera";
     tag = finalAttrs.version;
-    hash = "sha256-/xTjgIG6UOqbHNE7A2VYIeZcHVSG1vJdJiZWMjIj7d0=";
+    hash = "sha256-AAVd/pPPWuq2DGOWWxFuWT8MohTgFNLlBoT72cbyN9M=";
   };
 
   dependencies = [ valetudo-map-parser ];
