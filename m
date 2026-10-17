From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kernels-data: 0.16.1 -> 0.16.2
Date: Sat, 17 Oct 2026 12:45:27 +0000
Message-ID: <575241.patch.633143fe1156@nixpkgs.nixlore.dev>
In-Reply-To: <575241@nixpkgs.nixlore.dev>
References: <575241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575241/commits/633143fe115625602a8ff7d671df6af4074b8b32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kernels-data/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kernels-data/default.nix b/pkgs/development/python-modules/kernels-data/default.nix
index bb036f86ed34..6077a2f9f5b3 100644
--- a/pkgs/development/python-modules/kernels-data/default.nix
+++ b/pkgs/development/python-modules/kernels-data/default.nix
@@ -10,18 +10,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kernels-data";
-  version = "0.16.1";
+  version = "0.16.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "kernels_data";
     inherit (finalAttrs) version;
-    hash = "sha256-fcgEpfXyuJA6LwfZb2yMQopTnV2ibH+R6Wh6OOGbPxI=";
+    hash = "sha256-xFyIuMSbjYEwYVtep4tRYhtcXJTqR8kC1gAnUKvmEIo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ItMTFRgAk+hthmOsNVIlBIQReiY5ZMviR1Zp8pzL2QA=";
+    hash = "sha256-MVDCLYRu7aSFBlKRsaxck2M6k1eTR/bqcv8pFTvJoxw=";
   };
 
   build-system = [
