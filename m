From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 44.181.0 -> 44.216.0
Date: Wed, 04 Nov 2026 21:26:16 +0000
Message-ID: <583327.patch.e27b07387e37@nixpkgs.nixlore.dev>
In-Reply-To: <583327@nixpkgs.nixlore.dev>
References: <583327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583327/commits/e27b07387e371ed169639ff86c898e8be06bd7ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index bb142bdfe50b..b79be3fff2d6 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.181.0";
+  version = "44.216.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-u13YbgCuZNIMFMLXIBR33lLu9cwtLRfp9qOSt9cNFZk=";
+    hash = "sha256-FPRHXWcHgBnDSads+S8w3zT/MZIc6fXljbr3MOnDQpI=";
   };
 
   postPatch = ''
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-IvNJCbIjt7FGw+8uLvN1513QDbFuoZ7U2r1VcA66n2A=";
+    hash = "sha256-rCOThd1yIpHocL0NVRbHZjGjbOQcV7B5KEQzU+eIYvA=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
