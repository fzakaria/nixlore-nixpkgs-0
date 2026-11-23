From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] home-assistant-custom-components.midea-air-appliances-lan: 0.9.7 -> 0.9.8
Date: Mon, 23 Nov 2026 23:07:45 +0000
Message-ID: <592317.patch.e24e9cccfe56@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/e24e9cccfe56536d3c102e234b02a801d99c7f88
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/compare/v0.9.7...v0.9.8

Changelog: https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/releases/tag/v0.9.8
---
 .../custom-components/midea-air-appliances-lan/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
index e68d9b861e42..49727a2a99f5 100644
--- a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "nbogojevic";
   domain = "midea_dehumidifier_lan";
-  version = "0.9.7";
+  version = "0.9.8";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-midea-air-appliances-lan";
     rev = "v${version}";
-    hash = "sha256-Rya1mP4KcKA2ZZ16DpxOgXN7NA4Iv0q7PgS+fV5vZq0=";
+    hash = "sha256-1DYUMx0pDMoiwcTNfQmfSB0Asa2ZAlPu0R4bDeBNuEM=";
   };
 
   dependencies = [ midea-beautiful-air ];
