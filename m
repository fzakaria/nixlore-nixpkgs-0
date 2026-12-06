From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.shapely: fix cross compilation
Date: Sun, 06 Dec 2026 21:15:09 +0000
Message-ID: <598461.patch.3add3f5a1efb@nixpkgs.nixlore.dev>
In-Reply-To: <598461@nixpkgs.nixlore.dev>
References: <598461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598461/commits/3add3f5a1efbc3f5652232189f485bdf744f6184
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shapely/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index 260de87960b7..e6abd85b74ae 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
   build-system = [
     meson-python
     cython
+    numpy
   ];
 
   buildInputs = [
