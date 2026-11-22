From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.midea-air-appliances-lan: 0.9.7 -> 0.9.8
Date: Sun, 22 Nov 2026 04:37:05 +0000
Message-ID: <591585.patch.24fc391b24ca@nixpkgs.nixlore.dev>
In-Reply-To: <591585@nixpkgs.nixlore.dev>
References: <591585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591585/commits/24fc391b24caa5eb30b08217f5ecf9b40368e86e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
