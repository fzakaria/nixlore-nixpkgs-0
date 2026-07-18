From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] jank: fix formatting again
Date: Sat, 18 Jul 2026 04:18:13 +0000
Message-ID: <543118.patch.6d0c242281a0@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/6d0c242281a0444191dd759ebace4174b6810ba8
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index b0a2baf86fdd..b090e0449104 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  # Use LLVM 22 since it's the first LLVM version has all of jank's required changes upstreamed. Few performance regressions expected to be fixed in LLVM 23
+  # Use LLVM 22 since it's the first LLVM version that has all of jank's required changes upstreamed. Few performance regressions expected to be fixed in LLVM 23
   llvmPackages_22,
   cmake,
   ninja,
@@ -85,7 +85,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     "-DFETCHCONTENT_SOURCE_DIR_LIBDWARF=${libdwarf-lite-src}"
     "-DFETCHCONTENT_SOURCE_DIR_ZSTD=${zstd-src}"
     (lib.cmakeBool "jank_unity_build" true)
-    (lib.cmakeBool "jank_test" finalAttrs.doCheck) 
+    (lib.cmakeBool "jank_test" finalAttrs.doCheck)
   ];
 
   # This runs as a bash script just before CMake configures the project
