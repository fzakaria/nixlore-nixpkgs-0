From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-cli: 4.78.0 -> 4.79.0
Date: Tue, 13 Oct 2026 18:33:57 +0000
Message-ID: <573709.patch.9598bfa67fe1@nixpkgs.nixlore.dev>
In-Reply-To: <573709@nixpkgs.nixlore.dev>
References: <573709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573709/commits/9598bfa67fe1c3e5f00f9760bffd8b288d221cf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluent-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/confluent-cli/package.nix b/pkgs/by-name/co/confluent-cli/package.nix
index 6e999cd01dc7..304e9d131057 100644
--- a/pkgs/by-name/co/confluent-cli/package.nix
+++ b/pkgs/by-name/co/confluent-cli/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "confluent-cli";
-  version = "4.78.0";
+  version = "4.79.0";
 
   # To get the latest version:
   # curl -L https://cnfl.io/cli | sh -s -- -l | grep -v latest | sort -V | tail -n1
@@ -25,9 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${finalAttrs.version}/confluent_${finalAttrs.version}_${system}.tar.gz";
       hash = selectSystem {
-        x86_64-linux = "sha256-qucQOGtmjkJV9+kTUOcA69J8AnMYxzdNaML5NnHEkiA=";
-        aarch64-linux = "sha256-mFJeF4IGPpkpvA+nKBGmVrFuavsqOm1QZEKzY2Q9PbM=";
-        aarch64-darwin = "sha256-uezaNQ+ZRTbcYxQmwGWMR9yjD3vdvFAYRR4b4mnYH6g=";
+        x86_64-linux = "sha256-uoKgpl0VSvoxvXfOKWjIZslgDVQg32n46mOVzB6RnTg=";
+        aarch64-linux = "sha256-9XeK9e+Xhz11tKD778fnW6e+MiJo+tcBllME1AcFTe8=";
+        aarch64-darwin = "sha256-WgAO+m55fNXWRxQwAtm4LeaziZx13IO3uF42WqbUOb0=";
       };
     };
 
