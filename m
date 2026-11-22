From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tranquil-pds: 0.8.0 -> 0.9.1
Date: Sun, 22 Nov 2026 21:27:13 +0000
Message-ID: <591861.patch.d7710dd03992@nixpkgs.nixlore.dev>
In-Reply-To: <591861@nixpkgs.nixlore.dev>
References: <591861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591861/commits/d7710dd0399284345c329cb646e708f166251e28
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tangled.org/tranquil.farm/tranquil-pds/blob/main/CHANGELOG.md#090
https://tangled.org/tranquil.farm/tranquil-pds/blob/main/CHANGELOG.md#091
---
 pkgs/by-name/tr/tranquil-pds/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tranquil-pds/package.nix b/pkgs/by-name/tr/tranquil-pds/package.nix
index e14b9557c4c1..ca2372ef95e0 100644
--- a/pkgs/by-name/tr/tranquil-pds/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds/package.nix
@@ -5,21 +5,22 @@
   pkg-config,
   openssl,
   zstd,
+  sqlite,
   protobuf,
   nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tranquil-pds";
-  version = "0.8.0";
+  version = "0.9.1";
 
   src = fetchFromTangled {
     did = "did:plc:jj6ajj6duxnlthwtnob4qyuv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0/eBbeO31lCI99TNSSQlk9QaWzegpAuYyGCQMupPb9s=";
+    hash = "sha256-G+8jFPbBzXLE40sC8oxfSUVU1T8aFlb6GJJ+nGvs1iY=";
   };
 
-  cargoHash = "sha256-r6j925a6PfVKNLg60vxKRVw4rddLsGtQ0G2/KvyGw3Q=";
+  cargoHash = "sha256-MHnKgrT30Wi4B+nlm8i0EVm++zK3Q1lZtExYNP2vsFU=";
 
   __structuredAttrs = true;
 
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     zstd
+    sqlite
   ];
 
   # the tranquil test suite has shown itself virtually impossible to complete on most hardware thus stopping reviews.
