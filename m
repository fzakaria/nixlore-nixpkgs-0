From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] home-assistant-custom-components.pirate-weather: 1.9.3 -> 1.9.4
Date: Fri, 23 Oct 2026 20:24:32 +0000
Message-ID: <578029.patch.4e8bdb81be4a@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/4e8bdb81be4a6452a7eb52bd3e5369464bfcf854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Pirate-Weather/pirate-weather-ha/compare/v1.9.3...v1.9.4

Changelog: https://github.com/Pirate-Weather/pirate-weather-ha/releases/tag/v1.9.4
---
 .../custom-components/pirate-weather/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
index 3f93ad0dd10d..0d285ad046a4 100644
--- a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "Pirate-Weather";
   domain = "pirateweather";
-  version = "1.9.3";
+  version = "1.9.4";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "pirate-weather-ha";
     tag = "v${version}";
-    hash = "sha256-HFFFpLVzVk22/AKpliBP1rTRvcPW6F8+TAK8TIF/QWw=";
+    hash = "sha256-/KgVvITQ8Sqe/PSqWPS0nRm9oNRw9JPsoXlVczTIozg=";
   };
 
   nativeCheckInputs = [
