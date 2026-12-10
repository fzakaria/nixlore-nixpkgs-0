From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: 0-unstable-2026-11-03 -> 0-unstable-2026-12-10
Date: Thu, 10 Dec 2026 08:03:50 +0000
Message-ID: <600224.patch.36385e2a581d@nixpkgs.nixlore.dev>
In-Reply-To: <600224@nixpkgs.nixlore.dev>
References: <600224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600224/commits/36385e2a581dabe523fa03f5c8c16345144e4da2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0702aa1841a1dc84f5f0f844ea13d407c7910516)
---
 pkgs/by-name/do/dokieli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 18ef235e15d8..5988b7b288d0 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2026-11-03";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "e1de48743ace45cdbf4cc23caa902710d4a739bc";
-    hash = "sha256-86MIQkXGbYGSjlgOQHxZpi35QNS5iHbYKL+3HPwdw64=";
+    rev = "36249c02ed242616ac19fda10b3ee9bf29834bc3";
+    hash = "sha256-5HyRi3Ws0JfMHXV+qsGgqmIJCSeGO+WuSDx1xcLEacI=";
   };
 
   # fails in `preInstall` without doing this
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-snXQpcdHv/jkcFmTbjt+HrdE7gkrQqLbVv3nHDOYGW8=";
+    hash = "sha256-ymqoLFnVKyxko9CWBilNucdP+KXquSwcvzcae8omQt8=";
   };
 
   buildPhase = ''
