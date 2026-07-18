From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] jank: fix formatting
Date: Sat, 18 Jul 2026 04:18:12 +0000
Message-ID: <543118.patch.680c7d61a273@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/680c7d61a2730ab63bfe46570c535ad1a422d1a3
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 72e6f4b14b3b..b0a2baf86fdd 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -85,8 +85,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     "-DFETCHCONTENT_SOURCE_DIR_LIBDWARF=${libdwarf-lite-src}"
     "-DFETCHCONTENT_SOURCE_DIR_ZSTD=${zstd-src}"
     (lib.cmakeBool "jank_unity_build" true)
-    (lib.cmakeBool "jank_test" finalAttrs.doCheck)
-    # (lib.cmakeBool "jank_force_phase_2" true) # This phase 2 force should only be needed if we're not using CMAKE_BUILD_TYPE=Release. 
+    (lib.cmakeBool "jank_test" finalAttrs.doCheck) 
   ];
 
   # This runs as a bash script just before CMake configures the project
