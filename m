From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dart.objectbox_flutter_libs: mark as unfree
Date: Fri, 12 Sep 2025 08:11:30 +0000
Message-ID: <442299.patch.1b899f547f73@nixpkgs.nixlore.dev>
In-Reply-To: <442299@nixpkgs.nixlore.dev>
References: <442299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442299/commits/1b899f547f73862e8ee35a939a38ab417bc9f664
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../package-source-builders/objectbox_flutter_libs/default.nix   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
index 111f5244f34d..cbd03afece1a 100644
--- a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
@@ -25,6 +25,7 @@ let
       aarch64-linux = "sha256-kNlrBRR/qDEhdU34f4eDQLgYkYAIfFC8/of4rgL+m6k=";
     };
     stripRoot = false;
+    meta.license = lib.licenses.unfree; # the release tarball has a proprietary shared library
   };
 in
 stdenv.mkDerivation {
