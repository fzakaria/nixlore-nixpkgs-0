From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.geoarrow-rust: add geospatial team
Date: Wed, 25 Nov 2026 16:40:12 +0000
Message-ID: <593151.patch.e4321a599064@nixpkgs.nixlore.dev>
In-Reply-To: <593151@nixpkgs.nixlore.dev>
References: <593151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593151/commits/e4321a59906440b2d03bd36470c497a460f98c37
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoarrow-rust/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
index 82f568d4a263..85ffbd61af43 100644
--- a/pkgs/development/python-modules/geoarrow-rust/default.nix
+++ b/pkgs/development/python-modules/geoarrow-rust/default.nix
@@ -48,6 +48,7 @@ let
       mit
     ];
     maintainers = with lib.maintainers; [ daspk04 ];
+    teams = [ lib.teams.geospatial ];
   };
 
   buildGeoArrowPackage =
