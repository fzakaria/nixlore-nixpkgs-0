From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] rocmPackages.rocshmem: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:29 +0000
Message-ID: <557230.patch.e32942b9fca2@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/e32942b9fca222d7f4f4789a30ed4e7b05fc3061
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/rocshmem/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/rocshmem/default.nix b/pkgs/development/rocm-modules/rocshmem/default.nix
index b7bac8646f67..409a7c988956 100644
--- a/pkgs/development/rocm-modules/rocshmem/default.nix
+++ b/pkgs/development/rocm-modules/rocshmem/default.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true)
     (lib.cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
     (lib.cmakeFeature "ROCM_PATH" "${clr}")
