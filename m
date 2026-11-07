From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposilite: 3.6.4 -> 3.6.6
Date: Sat, 07 Nov 2026 20:37:48 +0000
Message-ID: <584679.patch.abf7d971675b@nixpkgs.nixlore.dev>
In-Reply-To: <584679@nixpkgs.nixlore.dev>
References: <584679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584679/commits/abf7d971675bb26169d396ceaba1515901daf2f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c4a1bd92f1ecc8d697986616497e475d6bf0c6c)
---
 pkgs/by-name/re/reposilite/package.nix  | 4 ++--
 pkgs/by-name/re/reposilite/plugins.json | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index efd607df7d1d..aeca6bbdf0cc 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Reposilite";
-  version = "3.6.4";
+  version = "3.6.6";
 
   src = fetchurl {
     url = "https://maven.reposilite.com/releases/com/reposilite/reposilite/${finalAttrs.version}/reposilite-${finalAttrs.version}-all.jar";
-    hash = "sha256-hCjTJix0vA4MCsrcuCavsbiNAwTZhMS1s3jNV2eCCG0=";
+    hash = "sha256-SmBThMFLhK+IEdR5f0HfU8aOPSr8qHz6VZoZbWfVmLY=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/re/reposilite/plugins.json b/pkgs/by-name/re/reposilite/plugins.json
index ac7bebb212ee..f17846566802 100644
--- a/pkgs/by-name/re/reposilite/plugins.json
+++ b/pkgs/by-name/re/reposilite/plugins.json
@@ -1,7 +1,7 @@
 {
   "checksum": "sha256-HprBnE5TAD9twBMlzLL96XgjDN+DFHt2z5+KR91Y1MU=",
-  "groovy": "sha256-zs6hMErwtSwu8oPBiho2tDsR9xn2LaXG6mM14TK1F0k=",
+  "groovy": "sha256-BdOmVpDOfJbDvQvRhyJzYF5j6jr31ekstqksHUgLEsU=",
   "migration": "sha256-WKL2tLNx86tXkjvoowzGrPnYrl7WlJtVeuyMwWq9gP0=",
   "prometheus": "sha256-pzX8rTZ2vOg176wjecr3h7deB4lzSOT74syod4AxNF4=",
-  "swagger": "sha256-Ugxi/iGej8UR7M8XXKW6h49++lGilVl6edTr5hjJF4s="
+  "swagger": "sha256-FBshJKrHiA2E2ePKDQv/zO7DXINWXT5frpc8CjShBE0="
 }
