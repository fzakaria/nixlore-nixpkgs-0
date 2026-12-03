From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.flightradar24: 2.7.0 -> 2.8.0
Date: Thu, 03 Dec 2026 21:43:52 +0000
Message-ID: <597222.patch.a332fbd1d8cd@nixpkgs.nixlore.dev>
In-Reply-To: <597222@nixpkgs.nixlore.dev>
References: <597222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597222/commits/a332fbd1d8cd4ce9b2969e5ea56a06978b4a18ae
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexandrErohin/home-assistant-flightradar24/compare/v2.7.0...v2.8.0

Changelog: https://github.com/AlexandrErohin/home-assistant-flightradar24/releases/tag/v2.8.0
---
 .../custom-components/flightradar24/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 216f4af338cc..ffc192d54808 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IsPMtkwOqNRUPH75khnF1y1rduIrGV+wAg1ePt2rDzM=";
+    hash = "sha256-EiGlRoqxpRXSLQxqPceRAnmSTRm63I1zeSbM/l5FjCQ=";
   };
 
   ignoreVersionRequirement = [
