From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] home-assistant-custom-components.thewatchman: enable tests that now work
Date: Thu, 06 Aug 2026 14:54:01 +0000
Message-ID: <549900.patch.b7b9a1a3e801@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/b7b9a1a3e801f5860e119ad544842c21e083e515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/thewatchman/package.nix    | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
index 11899f1cb21d..0242678f4cd8 100644
--- a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
@@ -37,8 +37,6 @@ buildHomeAssistantComponent rec {
   ];
 
   disabledTests = [
-    # the test relies on NOT changing the hass config_dir and tries to write into the nix store
-    "test_status_sensor_safe_mode"
     # flaky
     "test_automations_parsing"
     # Timing sensitive: Should still not be called (T=2.5 < T=3)
