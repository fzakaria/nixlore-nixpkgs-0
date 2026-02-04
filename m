From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2026-01-23 -> 2.0.0-unstable-2026-02-04
Date: Wed, 04 Feb 2026 06:49:19 +0000
Message-ID: <486832.patch.4479920d87ea@nixpkgs.nixlore.dev>
In-Reply-To: <486832@nixpkgs.nixlore.dev>
References: <486832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486832/commits/4479920d87ea6cbd159c687830d094a3bc4d495a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index f9d0a7a8b784..f34350d17091 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2026-01-23";
+  version = "2.0.0-unstable-2026-02-04";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "70f998d013b418f34fbeb055b282730deeef2212";
-    hash = "sha256-1dVIa2WVcR+PQ8xkEaps3YEWwMjnjcV7mBv0i2AzzAI=";
+    rev = "bd081b343ec43a702429e934901902ddc51f8b66";
+    hash = "sha256-OmOHIk38s1CVno4LHQegWRZUbMf3KEsOD2VaFCEM55E=";
   };
 
   buildInputs = [
