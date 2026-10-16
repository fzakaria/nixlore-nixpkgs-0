From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/37] home-assistant-custom-components.econet300: 1.3.4 -> 1.3.6
Date: Fri, 16 Oct 2026 21:01:59 +0000
Message-ID: <574983.patch.fecaf0342080@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/fecaf0342080d6c96b8abd7ed2fe0a14ef3ccc45
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration/compare/v1.3.4...v1.3.6

Changelog: https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration/releases/tag/v1.3.6
---
 .../home-assistant/custom-components/econet300/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/econet300/package.nix b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
index 8270195fe42f..8bd52a52ea01 100644
--- a/pkgs/servers/home-assistant/custom-components/econet300/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
@@ -5,7 +5,7 @@
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
-  version = "1.3.4";
+  version = "1.3.6";
   domain = "econet300";
   owner = "jontofront";
 
@@ -13,7 +13,7 @@ buildHomeAssistantComponent (finalAttrs: {
     owner = "jontofront";
     repo = "ecoNET-300-Home-Assistant-Integration";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tMr3sFanNL7Bz30hc0TxyOARJukWlTLG0XOWV61nIl4=";
+    hash = "sha256-R0Q4nmV36SYZ2rjgkHFd2xFLpsw8GPXMklVj8jzVkoA=";
   };
 
   meta = {
