From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] turingdb: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:40 +0000
Message-ID: <557230.patch.78bedc0019d7@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/78bedc0019d783f3918ac992a4d364bde0aaf8a0
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turingdb/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
index bc13009de94d..6882e1d147e4 100644
--- a/pkgs/by-name/tu/turingdb/package.nix
+++ b/pkgs/by-name/tu/turingdb/package.nix
@@ -114,7 +114,6 @@ turingstdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "NIX_BUILD" true)
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-fopenmp")
     (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-lgomp")
     (lib.cmakeFeature "FLEX_INCLUDE_DIR" "${lib.getDev flex}/include")
