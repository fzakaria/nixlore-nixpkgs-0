From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.econet300: 1.3.6 -> 1.3.9
Date: Fri, 20 Nov 2026 02:21:15 +0000
Message-ID: <590711.patch.38e1bc9fe41e@nixpkgs.nixlore.dev>
In-Reply-To: <590711@nixpkgs.nixlore.dev>
References: <590711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590711/commits/38e1bc9fe41e90388ad1eca27d719d6569368a8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/econet300/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/econet300/package.nix b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
index 8bd52a52ea01..d79e56b29ca4 100644
--- a/pkgs/servers/home-assistant/custom-components/econet300/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
@@ -5,7 +5,7 @@
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
-  version = "1.3.6";
+  version = "1.3.9";
   domain = "econet300";
   owner = "jontofront";
 
@@ -13,7 +13,7 @@ buildHomeAssistantComponent (finalAttrs: {
     owner = "jontofront";
     repo = "ecoNET-300-Home-Assistant-Integration";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R0Q4nmV36SYZ2rjgkHFd2xFLpsw8GPXMklVj8jzVkoA=";
+    hash = "sha256-K4QWDf+yueckqYdg/geHWG+G6PHTcWzXPRb816kju1M=";
   };
 
   meta = {
