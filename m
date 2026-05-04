From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.steam-controller: set license
Date: Mon, 04 May 2026 15:08:19 +0000
Message-ID: <516541.patch.e3417008fdd0@nixpkgs.nixlore.dev>
In-Reply-To: <516541@nixpkgs.nixlore.dev>
References: <516541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516541/commits/e3417008fdd0e03e6788796fd75709a13e5ad29b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/kodi-game/peripheral.steamcontroller/blob/master/LICENSE.md
---
 pkgs/applications/video/kodi/addons/steam-controller/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/kodi/addons/steam-controller/default.nix b/pkgs/applications/video/kodi/addons/steam-controller/default.nix
index 13e1258b8b68..4a39639a5b75 100644
--- a/pkgs/applications/video/kodi/addons/steam-controller/default.nix
+++ b/pkgs/applications/video/kodi/addons/steam-controller/default.nix
@@ -22,5 +22,6 @@ buildKodiBinaryAddon rec {
     description = "Binary addon for steam controller";
     platforms = lib.platforms.all;
     teams = [ lib.teams.kodi ];
+    license = lib.licenses.gpl2Only;
   };
 }
