From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] home-assistant-custom-components.blitzortung: enable tests that now work
Date: Thu, 06 Aug 2026 14:54:03 +0000
Message-ID: <549900.patch.2eb68ffe8230@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/2eb68ffe8230d762f0326330f6a95478905313c9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/blitzortung/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
index 102ba62329cd..5600f7edd3fd 100644
--- a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
@@ -28,11 +28,6 @@ buildHomeAssistantComponent (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # 2026.5.0 compat issue
-    "test_connect_with_server_stats"
-  ];
-
   meta = {
     description = "Custom Component for fetching lightning data from blitzortung.org";
     homepage = "https://github.com/mrk-its/homeassistant-blitzortung";
