From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speed-dreams: remove empty hydraPlatforms
Date: Wed, 14 Jan 2026 05:14:21 +0000
Message-ID: <479933.patch.964a2e05376a@nixpkgs.nixlore.dev>
In-Reply-To: <479933@nixpkgs.nixlore.dev>
References: <479933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479933/commits/964a2e05376a49d8cc6a9844784ac89f3d4281dc
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/speed-dreams/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/speed-dreams/default.nix b/pkgs/games/speed-dreams/default.nix
index b257e77934fd..64940145ddb1 100644
--- a/pkgs/games/speed-dreams/default.nix
+++ b/pkgs/games/speed-dreams/default.nix
@@ -154,7 +154,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
-    hydraPlatforms = [ ];
     mainProgram = "speed-dreams";
   };
 }
