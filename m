From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] home-assistant-custom-components.midea-air-appliances-lan: 0.9.6 -> 0.9.7
Date: Wed, 05 Aug 2026 17:38:26 +0000
Message-ID: <549606.patch.0ff60f074959@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/0ff60f074959ceae20141e1b8bcdeb657b75de74
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/compare/v0.9.6...v0.9.7

Changelog: https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/releases/tag/v0.9.7
---
 .../custom-components/midea-air-appliances-lan/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
index eb62d7767ac0..e68d9b861e42 100644
--- a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "nbogojevic";
   domain = "midea_dehumidifier_lan";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-midea-air-appliances-lan";
     rev = "v${version}";
-    hash = "sha256-61LAecJRHQi9/Wf4L25HwAMOV5Yzsr8irAnh5xuWJ7c=";
+    hash = "sha256-Rya1mP4KcKA2ZZ16DpxOgXN7NA4Iv0q7PgS+fV5vZq0=";
   };
 
   dependencies = [ midea-beautiful-air ];
