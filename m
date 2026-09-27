From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] home-assistant-custom-components.econet300: 1.3.2 -> 1.3.3
Date: Sun, 27 Sep 2026 16:36:35 +0000
Message-ID: <567554.patch.384d301e771f@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/384d301e771f4056c3978c837c74fac4c9dabdc7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration/releases/tag/v1.3.3

Now licensed under MIT.
---
 .../home-assistant/custom-components/econet300/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/econet300/package.nix b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
index e15dfd811d8e..0132a3f10f47 100644
--- a/pkgs/servers/home-assistant/custom-components/econet300/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
@@ -5,7 +5,7 @@
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
-  version = "1.3.2";
+  version = "1.3.3";
   domain = "econet300";
   owner = "jontofront";
 
@@ -13,7 +13,7 @@ buildHomeAssistantComponent (finalAttrs: {
     owner = "jontofront";
     repo = "ecoNET-300-Home-Assistant-Integration";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kbtp5yTsi7QEVaHrK+g/JcS9B3xS1TsH3t54lTPNgAI=";
+    hash = "sha256-nJ0xoSGmvPNqGKl8nYoNGfL5phXRbDzFsG/0HihLRmk=";
   };
 
   meta = {
@@ -21,6 +21,6 @@ buildHomeAssistantComponent (finalAttrs: {
     description = "Home Assistant component for Plum ecoNET300 devices";
     homepage = "https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration";
     maintainers = with lib.maintainers; [ implr ];
-    license = lib.licenses.unfree;
+    license = lib.licenses.mit;
   };
 })
