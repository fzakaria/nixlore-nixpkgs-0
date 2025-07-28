From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pim6sd: 0-unstable-2019-05-31 -> 0-unstable-2024-12-14
Date: Mon, 28 Jul 2025 23:51:52 +0000
Message-ID: <429220.patch.7278edf95bb8@nixpkgs.nixlore.dev>
In-Reply-To: <429220@nixpkgs.nixlore.dev>
References: <429220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429220/commits/7278edf95bb824f253e7c393d98b1d6984536ee1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pim6sd/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pi/pim6sd/package.nix b/pkgs/by-name/pi/pim6sd/package.nix
index 9ed9c6413fc3..d05f5ad4c261 100644
--- a/pkgs/by-name/pi/pim6sd/package.nix
+++ b/pkgs/by-name/pi/pim6sd/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "pim6sd";
-  version = "0-unstable-2019-05-31";
+  version = "0-unstable-2024-12-14";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "pim6sd";
-    rev = "fa3909529981dd705ba9ead0517222c30c581a4e";
-    sha256 = "0x7dyark2mp9xqz9cnmmgaf0z143vxn2835clllpji4ylg77zdjw";
+    rev = "9fd332d92af4fe8c92a70c1b6c2048ffddb0e48a";
+    hash = "sha256-iTukxjo63Smk6wX8SQsi49iNLpmxeN9JSkBZB5aBMaQ=";
   };
 
   nativeBuildInputs = [
@@ -24,12 +24,12 @@ stdenv.mkDerivation {
     flex
   ];
 
-  meta = with lib; {
+  meta = {
     description = "PIM for IPv6 sparse mode daemon";
     homepage = "https://github.com/troglobit/pim6sd";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ hexa ];
-    platforms = platforms.unix;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hexa ];
+    platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/pim6sd.x86_64-darwin
   };
 }
