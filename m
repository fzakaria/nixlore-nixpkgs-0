From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] rocmPackages.rocsparse: remove unneeded git dependency
Date: Sun, 21 Sep 2025 05:21:42 +0000
Message-ID: <444860.patch.584aa424a39f@nixpkgs.nixlore.dev>
In-Reply-To: <444860@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860/commits/584aa424a39fffda122279e495014c0e386e95af
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocsparse/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocsparse/default.nix b/pkgs/development/rocm-modules/6/rocsparse/default.nix
index 5b17880b2ea0..c16b67408fd3 100644
--- a/pkgs/development/rocm-modules/6/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsparse/default.nix
@@ -9,7 +9,6 @@
   rocprim,
   clr,
   gfortran,
-  git,
   gtest,
   boost,
   python3Packages,
@@ -49,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     rocprim
-    git
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
     gtest
