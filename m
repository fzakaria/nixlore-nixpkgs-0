From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.midea_ac_lan: 0.6.10 -> 0.6.11
Date: Fri, 06 Mar 2026 20:49:42 +0000
Message-ID: <497354.patch.d1b0335ffbab@nixpkgs.nixlore.dev>
In-Reply-To: <497354@nixpkgs.nixlore.dev>
References: <497354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497354/commits/d1b0335ffbab5b498916c872d322aa2bd7fac0dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wuwentao/midea_ac_lan/compare/v0.6.10...v0.6.11

Changelog: https://github.com/wuwentao/midea_ac_lan/releases/tag/v0.6.11
---
 .../home-assistant/custom-components/midea_ac_lan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
index f2d9c609fba7..187bbafcebae 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "wuwentao";
   domain = "midea_ac_lan";
-  version = "0.6.10";
+  version = "0.6.11";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = "v${version}";
-    hash = "sha256-xpa5xxqVEWxO4xa7ppFig09nDGfOoXpS9DDmjGU/zbc=";
+    hash = "sha256-s5Rk3xBVWBicKVCbPDTuwyMRaLqIG8ttGthtQtastBs=";
   };
 
   dependencies = [ midea-local ];
