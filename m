From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ormsgpack: 1.13.0 -> 1.13.1
Date: Thu, 19 Nov 2026 04:24:03 +0000
Message-ID: <590218.patch.52ab5faeb404@nixpkgs.nixlore.dev>
In-Reply-To: <590218@nixpkgs.nixlore.dev>
References: <590218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590218/commits/52ab5faeb404ed41de2d7ac0648e9884aa1e5a83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ormsgpack/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
index 9a96c13c19c6..c81e0223fd3d 100644
--- a/pkgs/development/python-modules/ormsgpack/default.nix
+++ b/pkgs/development/python-modules/ormsgpack/default.nix
@@ -18,19 +18,19 @@
 
 buildPythonPackage rec {
   pname = "ormsgpack";
-  version = "1.13.0";
+  version = "1.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ormsgpack";
     repo = "ormsgpack";
     tag = version;
-    hash = "sha256-O4497RObrvDViQVKbpsG2XCG4L570pDGpZEfIGDxEmM=";
+    hash = "sha256-b/JsPiG94FSlJuKhMKW/+DeOBKb3dFyB8c5UZH4uSBg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-6Xmu5GgcC6DuxBk4d/M3p8lboEhG5+8HwW2LnivpHHE=";
+    hash = "sha256-1FPhAi/ZdmkSzt3zTchLE7tCAgQa4rM47OhmlGrWRNE=";
   };
 
   build-system = [
