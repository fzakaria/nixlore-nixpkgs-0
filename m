From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.econet300: 1.3.4 -> 1.3.6
Date: Sun, 13 Sep 2026 09:48:36 +0000
Message-ID: <562841.patch.df7a09e0e240@nixpkgs.nixlore.dev>
In-Reply-To: <562841@nixpkgs.nixlore.dev>
References: <562841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562841/commits/df7a09e0e2409e66094e0686b508e68a4d60a02e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
