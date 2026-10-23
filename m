From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] home-assistant-custom-components.circadian_lighting: 2.1.6 -> 2.1.7
Date: Fri, 23 Oct 2026 20:24:25 +0000
Message-ID: <578029.patch.20fc2a5a7067@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/20fc2a5a706737ddd4efda89e72854bf2fd101ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/claytonjn/hass-circadian_lighting/compare/2.1.6...2.1.7

Changelog: https://github.com/claytonjn/hass-circadian_lighting/releases/tag/2.1.7
---
 .../custom-components/circadian_lighting/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix
index a3ce17d98791..991e1230ec78 100644
--- a/pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "claytonjn";
   domain = "circadian_lighting";
-  version = "2.1.6";
+  version = "2.1.7";
 
   src = fetchFromGitHub {
     owner = "claytonjn";
     repo = "hass-circadian_lighting";
     tag = version;
-    hash = "sha256-6S1wIO6UgPdUPt9oDCzIb4duUOql4KgnTd6MjRhrSb0=";
+    hash = "sha256-tFwlnZWfsxvVcG9VJklSgwHFwDM1ZIai60AStoB+Pus=";
   };
 
   passthru.updateScript = nix-update-script { };
