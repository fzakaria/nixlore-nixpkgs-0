From: "Eduwardo Horibe" <eduhoribe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] losslesscut-bin: 3.69.0 -> 3.70.2
Date: Tue, 24 Nov 2026 12:57:31 +0000
Message-ID: <592557.patch.52655d75184d@nixpkgs.nixlore.dev>
In-Reply-To: <592557@nixpkgs.nixlore.dev>
References: <592557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592557/commits/52655d75184d123ef45bf93d2436bc605853a491
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut-bin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut-bin/package.nix b/pkgs/by-name/lo/losslesscut-bin/package.nix
index 41a79a470162..bbceac12e18b 100644
--- a/pkgs/by-name/lo/losslesscut-bin/package.nix
+++ b/pkgs/by-name/lo/losslesscut-bin/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "losslesscut";
-  version = "3.69.0";
+  version = "3.70.2";
   metaCommon = {
     description = "Swiss army knife of lossless video/audio editing";
     homepage = "https://losslesscut.app/";
@@ -20,22 +20,22 @@ let
   };
   x86_64-appimage = callPackage ./build-from-appimage.nix {
     inherit pname version metaCommon;
-    hash = "sha256-F56q4nv/viWmVJpKcUR0EmtXwojO/DBwRvycYxOhJnY=";
+    hash = "sha256-6eoAyc9s3aENudnNE/ycoQ1hzcBGpg9e40DbZkMWSko=";
     inherit (buildPackages) makeWrapper;
   };
   x86_64-dmg = callPackage ./build-from-dmg.nix {
     inherit pname version metaCommon;
-    hash = "sha256-q4KNGmUsiVZhsVtoLYEQZWLg8R+ry4wtHkvyxP3d9ko=";
+    hash = "sha256-VQT1se1IXWlJKfZNucQVFs/oZvXcX4uyr6rX2amdl1w=";
     isAarch64 = false;
   };
   aarch64-dmg = callPackage ./build-from-dmg.nix {
     inherit pname version metaCommon;
-    hash = "sha256-x4AbSC3zvgOErMgXHVp9FsznDRWIhx40SxVarKOfpYs=";
+    hash = "sha256-PA4rPsJf7GbPDO80NFDZozPku6XWRFbDTNGOiRo/WUc=";
     isAarch64 = true;
   };
   x86_64-windows = callPackage ./build-from-windows.nix {
     inherit pname version metaCommon;
-    hash = "sha256-uvcQZXaZnhRg+RgFTjrUrjipVGmJLMahqXtBMfAoGOQ=";
+    hash = "sha256-F0DF8XuVLATPGxYSzzL1bGiogQXARRmVJsfqlnjTCbA=";
   };
 in
 (
