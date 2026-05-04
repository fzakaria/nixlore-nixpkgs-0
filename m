From: "Gregory Power" <31050507+gregorywaynepower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update Positron version hashes and binary links
Date: Mon, 04 May 2026 21:21:05 +0000
Message-ID: <516639.patch.3b379251ed5d@nixpkgs.nixlore.dev>
In-Reply-To: <516639@nixpkgs.nixlore.dev>
References: <516639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516639/commits/3b379251ed5dae24277fc80bb9ffa2e8e5a9c268
X-GitHub-Login: gregorywaynepower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 394eecb4b7f2..e5ea18e82098 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -25,7 +25,7 @@
 }:
 let
   pname = "positron-bin";
-  version = "2026.02.1-5";
+  version = "2026.05.0-179";
 in
 stdenv.mkDerivation {
   inherit version pname;
@@ -34,17 +34,17 @@ stdenv.mkDerivation {
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/mac/arm64/Positron-${version}-arm64.dmg";
-        hash = "sha256-wQ/ctA9q8i5hyi86VKF8cC/mDHVU1DRt1vnFBKdAAJI=";
+        hash = "sha256-vD4kZi1nVxgqkpMFOrGNVbC5t2YBQvOCHFBmnA36FL4=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/arm64/Positron-${version}-arm64.deb";
-        hash = "sha256-AW4jueFtdvrmIAm+d5/qjyViaSpue51dbyU4NYs3vaE=";
+        hash = "sha256-EbaN07sdv2xc4fD/x4KBAv7veqsdxuLDAthUjE2tWu8=";
       }
     else
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/x86_64/Positron-${version}-x64.deb";
-        hash = "sha256-aTVzJCsMARXciasGv7l/syFb3V81Ii6gVl6sBrEPFzM=";
+        hash = "sha256-BBs3VAaVmKyRjhVQttwjCanDt3f92GZ/Po+YVrsQARc=";
       };
 
   buildInputs = [
