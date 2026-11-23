From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] home-assistant-custom-components.pirate-weather: 1.9.4 -> 1.9.5
Date: Mon, 23 Nov 2026 23:07:46 +0000
Message-ID: <592317.patch.15dd5a251650@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/15dd5a251650763a54c8ee4c5b9fe3f68736ba00
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Pirate-Weather/pirate-weather-ha/compare/v1.9.4...v1.9.5

Changelog: https://github.com/Pirate-Weather/pirate-weather-ha/releases/tag/v1.9.5
---
 .../custom-components/pirate-weather/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
index cde793d36628..46f1b692ec30 100644
--- a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "Pirate-Weather";
   domain = "pirateweather";
-  version = "1.9.4";
+  version = "1.9.5";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "pirate-weather-ha";
     tag = "v${version}";
-    hash = "sha256-wxqn6EUpDtkagANYOP/m2R2CMyclSJJ268dXgPBSGVQ=";
+    hash = "sha256-Uxt9IpqgpqTwfQX3qREzUCaxTkVxfuR3OC+9QI662Z4=";
   };
 
   nativeCheckInputs = [
