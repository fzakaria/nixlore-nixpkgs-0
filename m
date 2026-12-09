From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mqtt-vacuum-camera: 2026.11.0 -> 2026.12.0
Date: Wed, 09 Dec 2026 14:34:55 +0000
Message-ID: <599861.patch.aabf9e897d71@nixpkgs.nixlore.dev>
In-Reply-To: <599861@nixpkgs.nixlore.dev>
References: <599861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599861/commits/aabf9e897d71fa93c9cdc73b9b4e5f5eb5d54d91
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sca075/mqtt_vacuum_camera/compare/2026.11.0...2026.12.0

Changelog: https://github.com/sca075/mqtt_vacuum_camera/releases/tag/2026.12.0
---
 .../custom-components/mqtt-vacuum-camera/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix b/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
index 1dd99aef86a7..b296a8d14645 100644
--- a/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "sca075";
   domain = "mqtt_vacuum_camera";
-  version = "2026.11.0";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     owner = "sca075";
     repo = "mqtt_vacuum_camera";
     tag = finalAttrs.version;
-    hash = "sha256-AAVd/pPPWuq2DGOWWxFuWT8MohTgFNLlBoT72cbyN9M=";
+    hash = "sha256-rELmtTR96zAt33epzzIJsFaI68I/mDa7JaYy+up0N3I=";
   };
 
   dependencies = [ valetudo-map-parser ];
