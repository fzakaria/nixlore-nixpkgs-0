From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flightgear: 2024.1.4 -> 2024.1.5
Date: Wed, 08 Apr 2026 05:56:55 +0000
Message-ID: <507795.patch.b6c924d59925@nixpkgs.nixlore.dev>
In-Reply-To: <507795@nixpkgs.nixlore.dev>
References: <507795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507795/commits/b6c924d5992517307baaa9b3b9b98be0aa92b26d
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/flightgear/flightgear/-/tags/2024.1.5
---
 pkgs/by-name/fl/flightgear/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 5b1d89423184..8ab1960ae548 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -34,7 +34,7 @@
 }:
 
 let
-  version = "2024.1.4";
+  version = "2024.1.5";
   data = stdenv.mkDerivation rec {
     pname = "flightgear-data";
     inherit version;
@@ -43,7 +43,7 @@ let
       owner = "flightgear";
       repo = "fgdata";
       tag = version;
-      hash = "sha256-0cIOyQhw/+jqwO1OddBC09ZnvrmtyjSoMhcu1tuwx4k=";
+      hash = "sha256-8B5wSYjkWuPEySpqBiprZ+jrHy01HA9+iX70wNAn81s=";
     };
 
     dontUnpack = true;
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     owner = "flightgear";
     repo = "flightgear";
     tag = version;
-    hash = "sha256-s897bsHsVP0OAcrwDVRTPz3YNJkynyErJpH18oLPl3Y=";
+    hash = "sha256-sORiO0SDChIVWIhGKelm7IE/cZ40gMqlZ1OoZZna7kI=";
   };
 
   nativeBuildInputs = [
