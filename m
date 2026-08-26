From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclair: 0.8.0 -> 0.14.2
Date: Wed, 26 Aug 2026 21:40:33 +0000
Message-ID: <556836.patch.35f088fac835@nixpkgs.nixlore.dev>
In-Reply-To: <556836@nixpkgs.nixlore.dev>
References: <556836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556836/commits/35f088fac8359e6b3adda29661c7740f34028a74
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eclair/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ec/eclair/package.nix b/pkgs/by-name/ec/eclair/package.nix
index e4188ae850b2..3aeb3da847d2 100644
--- a/pkgs/by-name/ec/eclair/package.nix
+++ b/pkgs/by-name/ec/eclair/package.nix
@@ -3,22 +3,22 @@
   stdenv,
   fetchzip,
   jq,
-  openjdk11,
+  openjdk21,
 }:
 
 stdenv.mkDerivation rec {
   pname = "eclair";
-  version = "0.8.0";
-  revision = "0077471";
+  version = "0.14.2";
+  revision = "3dd8d2d";
 
   src = fetchzip {
     url = "https://github.com/ACINQ/eclair/releases/download/v${version}/eclair-node-${version}-${revision}-bin.zip";
-    hash = "sha256-jkXdt1aQRVgItfFPuyh45uXjUFgJtKng/17Po5i7ang=";
+    hash = "sha256-4S2xAEGc1/9cs2n/fE4weIB7+oCqzH500QyTOaZew7A=";
   };
 
   propagatedBuildInputs = [
     jq
-    openjdk11
+    openjdk21
   ];
 
   installPhase = ''
