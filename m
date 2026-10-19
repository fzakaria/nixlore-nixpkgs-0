From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.weather-radar-card: fix remaining asset paths
Date: Mon, 19 Oct 2026 12:02:52 +0000
Message-ID: <575975.patch.8642d9d9b9d6@nixpkgs.nixlore.dev>
In-Reply-To: <575975@nixpkgs.nixlore.dev>
References: <575975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575975/commits/8642d9d9b9d6f745924981171163372329ff4e05
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/weather-radar-card/package.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
index 2330e3af2f68..be74a2b56657 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
@@ -17,7 +17,7 @@ buildNpmPackage (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace src/radar-toolbar.ts \
+    substituteInPlace src/marker-icon.ts src/radar-toolbar.ts src/weather-radar-card.ts \
       --replace-fail "/local/community/weather-radar-card/" "/local/nixos-lovelace-modules/"
   '';
 
