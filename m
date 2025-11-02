From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-trng-rs232-firmware: 1.0.0 -> 1.1.0
Date: Sun, 02 Nov 2025 13:00:09 +0000
Message-ID: <457793.patch.da4950fe1638@nixpkgs.nixlore.dev>
In-Reply-To: <457793@nixpkgs.nixlore.dev>
References: <457793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457793/commits/da4950fe16384dde3f72a5bc84cb7d73796a3505
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix b/pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix
index 73ab0d7ebfa4..c01ff57d0942 100644
--- a/pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix
+++ b/pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nitrokey-trng-rs232-firmware";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-trng-rs232-firmware";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vY/9KAGB6lTkkjW9zUiHA3wD2d35cEBVBTr12bHCy4k=";
+    hash = "sha256-d8H19UwJLTsvcUdYjBv3JJ7Iplrww5ytCIFoXnbrFUg=";
   };
 
   nativeBuildInputs = [ pkgsCross.avr.stdenv.cc ];
