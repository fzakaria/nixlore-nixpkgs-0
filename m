From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.plant: 2026.11.2 -> 2026.12.0
Date: Fri, 04 Dec 2026 15:01:12 +0000
Message-ID: <597531.patch.d3470ff8a2d1@nixpkgs.nixlore.dev>
In-Reply-To: <597531@nixpkgs.nixlore.dev>
References: <597531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597531/commits/d3470ff8a2d115c2f78e29cbda09462b22b95f25
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/olen/homeassistant-plant/compare/v2026.11.2...v2026.12.0

Changelog: https://github.com/Olen/homeassistant-plant/releases/tag/v2026.12.0
---
 .../home-assistant/custom-components/plant/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/plant/package.nix b/pkgs/servers/home-assistant/custom-components/plant/package.nix
index 9989714c038f..cddd0257d347 100644
--- a/pkgs/servers/home-assistant/custom-components/plant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/plant/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "plant";
-  version = "2026.11.2";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-plant";
     tag = "v${version}";
-    hash = "sha256-jxNGNh852sW+fRkTQlRaTMMupGhgSikhWhWLMHiJR+E=";
+    hash = "sha256-nx926/6fbVfz1wuKygfGPsabfuDIufNi/xY/VMynkw8=";
   };
 
   dependencies = [
