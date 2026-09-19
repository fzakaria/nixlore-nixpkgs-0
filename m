From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: 5.10.2 -> 5.10.3
Date: Sat, 19 Sep 2026 04:10:10 +0000
Message-ID: <564782.patch.68fbffb86497@nixpkgs.nixlore.dev>
In-Reply-To: <564782@nixpkgs.nixlore.dev>
References: <564782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564782/commits/68fbffb864975c5eb9e42e7a6511d59e67b4e7d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebank/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
index e7026b74bd4a..9db06669457c 100644
--- a/pkgs/by-name/ho/homebank/package.nix
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -13,10 +13,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "homebank";
-  version = "5.10.2";
+  version = "5.10.3";
   src = fetchurl {
     url = "https://www.gethomebank.org/public/sources/homebank-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8L6v4H6iIVXI+OJneY1usF1uAV1WYLlvs0/eylprxMc=";
+    hash = "sha256-V03lBMzq/bYTj/ouA75WetZriizq7zQ04Hymlegt2eM=";
   };
 
   nativeBuildInputs = [
