From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-07-09 -> 2026.1.0-unstable-2026-07-14
Date: Fri, 17 Jul 2026 06:35:48 +0000
Message-ID: <542831.patch.10b284926066@nixpkgs.nixlore.dev>
In-Reply-To: <542831@nixpkgs.nixlore.dev>
References: <542831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542831/commits/10b28492606683683ff04160239c5f1ab0e4a869
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index ed9562e740cc..bff7a9cac5ea 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-07-09";
+  version = "2026.1.0-unstable-2026-07-14";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "5ce3de85301c9cdb0e2c2e024f03d94cb42bfd62";
-    hash = "sha256-k4uAdsEIVYgHPrfl5m2CezQwi4ZGlItgq/e0cHd1TzY=";
+    rev = "b4cfbcaa30e662d7543687da9fd9eb210b38fe36";
+    hash = "sha256-u0+yMWAHTfK+fa7jOx7Qqgo6lrkrYhNQe3pIXpAlLBE=";
   };
 
   aruco = callPackage ./aruco.nix { };
