From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.cartopy: add geospatial team
Date: Fri, 15 May 2026 10:48:07 +0000
Message-ID: <520390.patch.bfc1d590a840@nixpkgs.nixlore.dev>
In-Reply-To: <520390@nixpkgs.nixlore.dev>
References: <520390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520390/commits/bfc1d590a84023507bfbcfa0a9476dc7eac1a7f6
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cartopy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 2c82eae651f0..fca8fde9ec84 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -95,6 +95,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/SciTools/cartopy/releases/tag/v${version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
+    teams = [ lib.teams.geospatial ];
     mainProgram = "feature_download";
   };
 }
