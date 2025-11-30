From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinsel: unstable-2021-09-13 -> 0-unstable-2022-03-27, license is MIT now
Date: Sun, 30 Nov 2025 12:35:41 +0000
Message-ID: <466553.patch.c368e7a0c177@nixpkgs.nixlore.dev>
In-Reply-To: <466553@nixpkgs.nixlore.dev>
References: <466553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466553/commits/c368e7a0c17782e1f96ba957ebd8df15181fb590
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Nooo37/pinsel/compare/24b0205ca041511b3efb2a75ef296539442f9f54...4955b93365a1816bffbddc3d2ddfe3f4b3d60107
---
 pkgs/by-name/pi/pinsel/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pinsel/package.nix b/pkgs/by-name/pi/pinsel/package.nix
index 4699aabe70b6..f67d2c0d07d1 100644
--- a/pkgs/by-name/pi/pinsel/package.nix
+++ b/pkgs/by-name/pi/pinsel/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "pinsel";
-  version = "unstable-2021-09-13";
+  version = "0-unstable-2022-03-27";
 
   src = fetchFromGitHub {
     owner = "Nooo37";
     repo = "pinsel";
-    rev = "24b0205ca041511b3efb2a75ef296539442f9f54";
-    sha256 = "sha256-w+jiKypZODsmZq3uWGNd8PZhe1SowHj0thcQTX8WHfQ=";
+    rev = "4955b93365a1816bffbddc3d2ddfe3f4b3d60107";
+    hash = "sha256-H5DCAb8lJx2W4LNeGV+WOIiLUHsRVv1gSU2YMegkDFM=";
   };
 
   strictDeps = true;
@@ -40,8 +40,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Minimal screenshot annotation tool with lua config";
     homepage = "https://github.com/Nooo37/pinsel";
-    # no license
-    license = licenses.unfree;
+    license = licenses.mit;
     maintainers = with maintainers; [ lom ];
     mainProgram = "pinsel";
   };
