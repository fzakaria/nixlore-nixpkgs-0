From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-cli: 4.79.0 -> 4.82.0
Date: Sun, 25 Oct 2026 11:28:43 +0000
Message-ID: <578756.patch.df4d78b23d75@nixpkgs.nixlore.dev>
In-Reply-To: <578756@nixpkgs.nixlore.dev>
References: <578756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578756/commits/df4d78b23d753979dda021955e97a112629e7d91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluent-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/confluent-cli/package.nix b/pkgs/by-name/co/confluent-cli/package.nix
index 304e9d131057..00094cf68c01 100644
--- a/pkgs/by-name/co/confluent-cli/package.nix
+++ b/pkgs/by-name/co/confluent-cli/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "confluent-cli";
-  version = "4.79.0";
+  version = "4.82.0";
 
   # To get the latest version:
   # curl -L https://cnfl.io/cli | sh -s -- -l | grep -v latest | sort -V | tail -n1
@@ -25,9 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${finalAttrs.version}/confluent_${finalAttrs.version}_${system}.tar.gz";
       hash = selectSystem {
-        x86_64-linux = "sha256-uoKgpl0VSvoxvXfOKWjIZslgDVQg32n46mOVzB6RnTg=";
-        aarch64-linux = "sha256-9XeK9e+Xhz11tKD778fnW6e+MiJo+tcBllME1AcFTe8=";
-        aarch64-darwin = "sha256-WgAO+m55fNXWRxQwAtm4LeaziZx13IO3uF42WqbUOb0=";
+        x86_64-linux = "sha256-Lc1aRoTgqiyLlvaIbPRUt5ANJubfnZ9dv81VJCjUGOI=";
+        aarch64-linux = "sha256-Z7AHZLAc6UlRT6+v5R4MvfOKEulZKxHLwtMBPA0fm1U=";
+        aarch64-darwin = "sha256-CSzVA0qPFiYnMsUEp1d8WuxDlq1Sey5yMvcgSbHEGeQ=";
       };
     };
 
