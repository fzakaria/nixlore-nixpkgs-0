From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremc: 0.9.6 -> u094
Date: Mon, 01 Jun 2026 10:54:11 +0000
Message-ID: <526698.patch.8a7821aa5de7@nixpkgs.nixlore.dev>
In-Reply-To: <526698@nixpkgs.nixlore.dev>
References: <526698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526698/commits/8a7821aa5de7ad1bd4bb998a5142fd63e3581dd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tremc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tremc/package.nix b/pkgs/by-name/tr/tremc/package.nix
index 59220f0bf27a..470831b5d3d7 100644
--- a/pkgs/by-name/tr/tremc/package.nix
+++ b/pkgs/by-name/tr/tremc/package.nix
@@ -9,7 +9,7 @@
   useGeoIP ? false, # Require /var/lib/geoip-databases/GeoIP.dat
 }:
 let
-  version = "0.9.6";
+  version = "u094";
 in
 python3Packages.buildPythonApplication {
   pname = "tremc";
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication {
     owner = "tremc";
     repo = "tremc";
     tag = version;
-    hash = "sha256-GbQ1x973M9sP9360gEzCypU7JlxwH/Uo/tUUQRlNfC8=";
+    hash = "sha256-nsznu4CaLtq3mhDKtDrx8IKbO5grr571YR6NT3EeMbQ=";
   };
 
   pythonPath =
