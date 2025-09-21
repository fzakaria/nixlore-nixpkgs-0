From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] rocmPackages.hipfft: remove unneeded git dependency
Date: Sun, 21 Sep 2025 05:21:40 +0000
Message-ID: <444860.patch.48ed59bf1548@nixpkgs.nixlore.dev>
In-Reply-To: <444860@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860/commits/48ed59bf15482ad39e014ef7ea43df8d37716a44
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/hipfft/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/hipfft/default.nix b/pkgs/development/rocm-modules/6/hipfft/default.nix
index 1002b0b3d16f..bd4c2505eb6c 100644
--- a/pkgs/development/rocm-modules/6/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/6/hipfft/default.nix
@@ -6,7 +6,6 @@
   cmake,
   rocm-cmake,
   clr,
-  git,
   rocfft,
   gtest,
   boost,
@@ -47,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     clr
-    git
     cmake
     rocm-cmake
   ];
