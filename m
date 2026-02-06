From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pikchr: 0-unstable-2025-05-12 -> 0-unstable-2026-01-02
Date: Fri, 06 Feb 2026 12:36:28 +0000
Message-ID: <487607.patch.bae1d325cb01@nixpkgs.nixlore.dev>
In-Reply-To: <487607@nixpkgs.nixlore.dev>
References: <487607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487607/commits/bae1d325cb01fa1cbb600c70958d9eb0c2f9e439
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pikchr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pikchr/package.nix b/pkgs/by-name/pi/pikchr/package.nix
index 02ae12243c53..903f2e0634d3 100644
--- a/pkgs/by-name/pi/pikchr/package.nix
+++ b/pkgs/by-name/pi/pikchr/package.nix
@@ -10,12 +10,12 @@
 stdenv.mkDerivation {
   pname = "pikchr";
   # To update, use the last check-in in https://pikchr.org/home/timeline?r=trunk
-  version = "0-unstable-2025-05-12";
+  version = "0-unstable-2026-01-02";
 
   src = fetchfossil {
     url = "https://pikchr.org/home";
-    rev = "2972d1d24849d4c3";
-    hash = "sha256-IZ9m1xa2bO9Sd6XYROkNz6PloLEbR3d3JpSSYyDJR8I=";
+    rev = "ec28d04c3ec6fb76";
+    hash = "sha256-L9o/CIomXfotltoBdDsm5uocBVj4UnkGBk6ySySmvaw=";
   };
 
   # can't open generated html files
