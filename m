From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] home-assistant-custom-components.scene_presets: 2.4.0 -> 2.5.0
Date: Mon, 23 Nov 2026 23:07:49 +0000
Message-ID: <592317.patch.14765a68da1f@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/14765a68da1f3a6bb8f4d18fb214efb8a1b66309
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Hypfer/hass-scene_presets/compare/2.4.0...2.5.0

Changelog: https://github.com/Hypfer/hass-scene_presets/releases/tag/2.5.0
---
 .../custom-components/scene_presets/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
index 86066f9c1856..f6d8957332eb 100644
--- a/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "Hypfer";
   domain = "scene_presets";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "Hypfer";
     repo = "hass-scene_presets";
     tag = version;
-    hash = "sha256-pHY68H0nr7eO3tGtVLtzj6cOZO3+VxC00VZmhZy+2Pk=";
+    hash = "sha256-UvrtcZc4afG9kSTsoBX9s5UsIewrkHvLDgKo/DrcamE=";
   };
 
   npmDeps = fetchNpmDeps {
