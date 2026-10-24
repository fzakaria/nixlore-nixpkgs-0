From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 44.151.2 -> 44.181.0
Date: Sat, 24 Oct 2026 00:51:05 +0000
Message-ID: <578107.patch.ae9ea63b0600@nixpkgs.nixlore.dev>
In-Reply-To: <578107@nixpkgs.nixlore.dev>
References: <578107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578107/commits/ae9ea63b06002f8a941ec67b0dc7010de6018663
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 91f835c8abb0..bb142bdfe50b 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.151.2";
+  version = "44.181.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-vLZofovZvrlcJllCCCA46cl6wKGX46dDLX9rXZYrCV4=";
+    hash = "sha256-u13YbgCuZNIMFMLXIBR33lLu9cwtLRfp9qOSt9cNFZk=";
   };
 
   postPatch = ''
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-DKkJ2SqDdpU/Qhs9xHv1WDPSDEipftyX704pUraNm3k=";
+    hash = "sha256-IvNJCbIjt7FGw+8uLvN1513QDbFuoZ7U2r1VcA66n2A=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
