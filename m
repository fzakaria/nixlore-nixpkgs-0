From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.plant: 2026.11.1 -> 2026.11.2
Date: Fri, 20 Nov 2026 01:36:35 +0000
Message-ID: <590697.patch.2579da4dea64@nixpkgs.nixlore.dev>
In-Reply-To: <590697@nixpkgs.nixlore.dev>
References: <590697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590697/commits/2579da4dea6435c7d80582a2c689ffb8f6b77461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/olen/homeassistant-plant/compare/v2026.11.1...v2026.11.2

Changelog: https://github.com/Olen/homeassistant-plant/releases/tag/v2026.11.2
---
 .../home-assistant/custom-components/plant/package.nix      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/plant/package.nix b/pkgs/servers/home-assistant/custom-components/plant/package.nix
index 3953e49fae8f..9989714c038f 100644
--- a/pkgs/servers/home-assistant/custom-components/plant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/plant/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "plant";
-  version = "2026.11.1";
+  version = "2026.11.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-plant";
     tag = "v${version}";
-    hash = "sha256-vKaPvO+sNOlq+C0VNXsRrdlpCNO0pmp0FnXRs2a5WZk=";
+    hash = "sha256-jxNGNh852sW+fRkTQlRaTMMupGhgSikhWhWLMHiJR+E=";
   };
 
   dependencies = [
@@ -32,6 +32,8 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
+  dontUsePytestXdist = true;
+
   meta = {
     description = "Alternative Plant component of home assistant";
     homepage = "https://github.com/Olen/homeassistant-plant";
