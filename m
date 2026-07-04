From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalp: 0-unstable-2024-08-28 -> 0-unstable-2026-06-29
Date: Sat, 04 Jul 2026 19:52:03 +0000
Message-ID: <538472.patch.3602c01cc133@nixpkgs.nixlore.dev>
In-Reply-To: <538472@nixpkgs.nixlore.dev>
References: <538472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538472/commits/3602c01cc133c9016549b987fc48a39b87fb066b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalp/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scalp/package.nix b/pkgs/by-name/sc/scalp/package.nix
index f574d7467d8c..b063c8afee9a 100644
--- a/pkgs/by-name/sc/scalp/package.nix
+++ b/pkgs/by-name/sc/scalp/package.nix
@@ -14,17 +14,16 @@
 
 stdenv.mkDerivation rec {
   pname = "scalp";
-  version = "0-unstable-2024-08-28";
+  version = "0-unstable-2026-06-29";
 
   src = fetchgit {
     url = "https://digidev.digi.e-technik.uni-kassel.de/git/scalp.git";
     # mirrored at https://git.sr.ht/~weijia/scalp
-    rev = "4a8e8b850a57328d9377ea7955c27c437394ebd3";
-    hash = "sha256-6OEf3yWFBmTKgeTMojRMRf/t9Ec1i851Lx3mQjCeOuw=";
+    rev = "91b4e52db746b0d25f6866143ee7a4a0defdeec5";
+    hash = "sha256-0VKBdz/XU2Pd9fsKBga/2KBexCqs/DyUpih1Qx2JLeA=";
   };
 
   postPatch = ''
-    sed -i "1i\#include <cstdint>" src/ScaLP/Solver.cpp
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required (VERSION 3.3.2)" "cmake_minimum_required (VERSION 3.5)" \
       --replace-fail "\''$ORIGIN" "\''${CMAKE_INSTALL_PREFIX}/lib" \
