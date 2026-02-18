From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.pirate-weather: 1.8.3 -> 1.8.4
Date: Wed, 18 Feb 2026 22:54:27 +0000
Message-ID: <491898.patch.3c8e37636fbc@nixpkgs.nixlore.dev>
In-Reply-To: <491898@nixpkgs.nixlore.dev>
References: <491898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491898/commits/3c8e37636fbc57b40edc56f86582a5c4258ffd6b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Pirate-Weather/pirate-weather-ha/compare/v1.8.3...v1.8.4

Changelog: https://github.com/Pirate-Weather/pirate-weather-ha/releases/tag/v1.8.4
---
 .../custom-components/pirate-weather/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
index 05515a10dd4c..1ef7554d5dca 100644
--- a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "Pirate-Weather";
   domain = "pirateweather";
-  version = "1.8.3";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "pirate-weather-ha";
     tag = "v${version}";
-    hash = "sha256-0IEuMuzTj6puUXYr815ZOn5pqu11R+uhKKsSVtxMvHM=";
+    hash = "sha256-rGjpjO4Jnm1SuQBiqhzb80lNonUKmX0tkAL+DhLxMnw=";
   };
 
   nativeCheckInputs = [
