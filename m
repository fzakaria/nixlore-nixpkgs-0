From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] home-assistant-custom-components.plant: enable tests that now work
Date: Thu, 06 Aug 2026 14:53:58 +0000
Message-ID: <549900.patch.4c1eabfb1777@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/4c1eabfb177778acf66951c9735cd4d94cae15ce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/plant/package.nix      | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/plant/package.nix b/pkgs/servers/home-assistant/custom-components/plant/package.nix
index d0c610193893..de0e4670cacb 100644
--- a/pkgs/servers/home-assistant/custom-components/plant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/plant/package.nix
@@ -30,12 +30,6 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # pytest_homeassistant_custom_component wants to write into its nix store path
-    "tests/test_conditions.py"
-    "tests/test_triggers.py"
-  ];
-
   meta = {
     description = "Alternative Plant component of home assistant";
     homepage = "https://github.com/Olen/homeassistant-plant";
