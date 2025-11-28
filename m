From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.adaptive_lighting: 1.26.0 -> 1.28.0
Date: Fri, 28 Nov 2025 17:16:53 +0000
Message-ID: <465997.patch.e522acb58213@nixpkgs.nixlore.dev>
In-Reply-To: <465997@nixpkgs.nixlore.dev>
References: <465997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465997/commits/e522acb58213e3d2b87c2a99e64fb59f2249abf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/basnijholt/adaptive-lighting/releases/tag/v1.27.0
https://github.com/basnijholt/adaptive-lighting/releases/tag/v1.28.0
---
 .../custom-components/adaptive_lighting/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
index 6a6fcf5e01ce..1847719d66e9 100644
--- a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "basnijholt";
   domain = "adaptive_lighting";
-  version = "1.26.0";
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "basnijholt";
     repo = "adaptive-lighting";
     tag = "v${version}";
-    hash = "sha256-I8pay2cWj604PQxOBLkaWjcj56dtbaAiBCv6LQQM6XI=";
+    hash = "sha256-FyDspw/Sk7h5Kh3lq17DmGbkJlVP0CLfAX0GL7DVF0k=";
   };
 
   dependencies = [
@@ -22,7 +22,7 @@ buildHomeAssistantComponent rec {
   ];
 
   meta = with lib; {
-    changelog = "https://github.com/basnijholt/adaptive-lighting/releases/tag/${version}";
+    changelog = "https://github.com/basnijholt/adaptive-lighting/releases/tag/${src.tag}";
     description = "Home Assistant Adaptive Lighting Plugin - Sun Synchronized Lighting";
     homepage = "https://github.com/basnijholt/adaptive-lighting";
     maintainers = with maintainers; [ mindstorms6 ];
