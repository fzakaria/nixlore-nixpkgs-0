From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] magnum-plugins: remove wrong mesh-optimizer option
Date: Wed, 04 Nov 2026 13:27:08 +0000
Message-ID: <583190.patch.2c16f2377f88@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/2c16f2377f88e4095c8bc76fbfb8d44b67278e83
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magnum-plugins/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index ddf3587d48e0..89d71992655f 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -51,7 +51,6 @@
   withKtxImageConverter ? false,
   withKtxImporter ? false,
   withLunaSvgImporter ? false,
-  withMeshOptimizer ? false,
   withMeshOptimizerSceneConverter ? false,
   withMiniExrImageConverter ? false,
   withOpenExrImageConverter ? true,
@@ -168,7 +167,6 @@ stdenv.mkDerivation (_finalAttrs: {
     (lib.cmakeBool "MAGNUM_WITH_JPEGIMPORTER" withJpegImporter)
     (lib.cmakeBool "MAGNUM_WITH_KTXIMAGECONVERTER" withKtxImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_KTXIMPORTER" withKtxImporter)
-    (lib.cmakeBool "MAGNUM_WITH_MESHOPTIMIZER" withMeshOptimizer)
     (lib.cmakeBool "MAGNUM_WITH_MESHOPTIMIZERSCENECONVERTER" withMeshOptimizerSceneConverter)
     (lib.cmakeBool "MAGNUM_WITH_MINIEXRIMAGECONVERTER" withMiniExrImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_OPENEXRIMAGECONVERTER" withOpenExrImageConverter)
