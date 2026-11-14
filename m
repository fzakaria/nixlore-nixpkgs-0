From: "Victor Fuentes" <vlinkz@snowflakeos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.haskell-gi: 0.26.17 -> 0.26.19
Date: Sat, 14 Nov 2026 04:38:39 +0000
Message-ID: <587963.patch.f6efad9567cf@nixpkgs.nixlore.dev>
In-Reply-To: <587963@nixpkgs.nixlore.dev>
References: <587963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587963/commits/f6efad9567cfa3ce44809b3893893faf18556d95
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6dd45813200e..271e4abebe28 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -311858,8 +311858,8 @@ self: {
         }:
         mkDerivation {
           pname = "haskell-gi";
-          version = "0.26.17";
-          sha256 = "0vg75z5qgf0km59gv6dvpzckyxdli3i5d8lk8xck55smaf9h6f6i";
+          version = "0.26.19";
+          sha256 = "sha256-23BGZ4eZV8NBwnSX1kWoBkQ+NvI9OLmSSPe1dSQBl00=";
           setupHaskellDepends = [
             base
             Cabal
