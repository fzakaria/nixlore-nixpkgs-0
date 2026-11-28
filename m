From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 44.247.1 -> 45.3.2
Date: Sat, 28 Nov 2026 12:51:38 +0000
Message-ID: <594559.patch.f1a7c96750af@nixpkgs.nixlore.dev>
In-Reply-To: <594559@nixpkgs.nixlore.dev>
References: <594559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594559/commits/f1a7c96750af4b66ec0cfda11fed5dec5990c656
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 674694dc4d5e..1f28752f64cd 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.247.1";
+  version = "45.3.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-P0tlgSjt3OY6UymMoPobz1NAUmh5gLm2NqpL9JG91fM=";
+    hash = "sha256-N8NK+OJVaQ3SapbvH+RcyotdIqsbipZmBMNkAsz9Jpk=";
   };
 
   postPatch = ''
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-KM5vpUTleTwzsIgmHp3qRNy4FBa0INURWXAlvDq33KI=";
+    hash = "sha256-0Iv5sPIczFNDgIPgt+R2IeeGFS/nMrlSBaIVEj0B4FI=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
