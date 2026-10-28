From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyperscan: fix eval
Date: Wed, 28 Oct 2026 16:05:00 +0000
Message-ID: <580108.patch.27e0bab5f665@nixpkgs.nixlore.dev>
In-Reply-To: <580108@nixpkgs.nixlore.dev>
References: <580108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580108/commits/27e0bab5f665faabf7aaa5437f054f091a501bea
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hyperscan/default.nix b/pkgs/development/python-modules/hyperscan/default.nix
index 5fcdb14b8e81..747ca37bc0dd 100644
--- a/pkgs/development/python-modules/hyperscan/default.nix
+++ b/pkgs/development/python-modules/hyperscan/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   env.CMAKE_ARGS = lib.toString [
-    (lib.cmakeFeature "HS_SRC_ROOT" pkgs.hyperscan.src.outPath)
+    (lib.cmakeFeature "HS_SRC_ROOT" pkgs.vectorscan.src.outPath)
     (lib.cmakeFeature "HS_BUILD_LIB_ROOT" "${lib-deps}/lib")
   ];
 
