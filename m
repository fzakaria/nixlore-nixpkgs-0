From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-cli: 4.76.0 -> 4.78.0
Date: Fri, 02 Oct 2026 09:34:26 +0000
Message-ID: <569379.patch.248181a8e13d@nixpkgs.nixlore.dev>
In-Reply-To: <569379@nixpkgs.nixlore.dev>
References: <569379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569379/commits/248181a8e13dd8dba7a8ee028aef2d3882780759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluent-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/confluent-cli/package.nix b/pkgs/by-name/co/confluent-cli/package.nix
index 286f880f3935..6e999cd01dc7 100644
--- a/pkgs/by-name/co/confluent-cli/package.nix
+++ b/pkgs/by-name/co/confluent-cli/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "confluent-cli";
-  version = "4.76.0";
+  version = "4.78.0";
 
   # To get the latest version:
   # curl -L https://cnfl.io/cli | sh -s -- -l | grep -v latest | sort -V | tail -n1
@@ -25,9 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${finalAttrs.version}/confluent_${finalAttrs.version}_${system}.tar.gz";
       hash = selectSystem {
-        x86_64-linux = "sha256-dAwJE1gVgrq5ECfoy4Zq/WtkUduTLNyhbhQkqrPPaTo=";
-        aarch64-linux = "sha256-INt9fNKXOvGy7CKtUlZwPdoJd2Ga5r0qOmteTGOeWm8=";
-        aarch64-darwin = "sha256-voNxQesd3csngA3OBdc7NynfLIfAhtx5vasTaU1MUDc=";
+        x86_64-linux = "sha256-qucQOGtmjkJV9+kTUOcA69J8AnMYxzdNaML5NnHEkiA=";
+        aarch64-linux = "sha256-mFJeF4IGPpkpvA+nKBGmVrFuavsqOm1QZEKzY2Q9PbM=";
+        aarch64-darwin = "sha256-uezaNQ+ZRTbcYxQmwGWMR9yjD3vdvFAYRR4b4mnYH6g=";
       };
     };
 
