From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musicus: 0.1.0 -> 0.2.0
Date: Fri, 28 Aug 2026 04:50:21 +0000
Message-ID: <557249.patch.20572f0c4802@nixpkgs.nixlore.dev>
In-Reply-To: <557249@nixpkgs.nixlore.dev>
References: <557249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557249/commits/20572f0c48021baf74dc89745a7ea3f8f9b07270
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musicus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musicus/package.nix b/pkgs/by-name/mu/musicus/package.nix
index fda320de1a16..ee885d418a00 100644
--- a/pkgs/by-name/mu/musicus/package.nix
+++ b/pkgs/by-name/mu/musicus/package.nix
@@ -22,18 +22,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "musicus";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "johrpan";
     repo = "musicus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6+JcgseNgHN7q6v0+gcDmZKA7wr52QVG1lncxNynORU=";
+    hash = "sha256-dRioyeyfCZJVZIJUEGlO7AK+s1Ry+JPcIrMNOe+C4V0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-PWqt5G+OjijyAoSj61iUjWBT6bV5d54okF/vm0+hWsA=";
+    hash = "sha256-asrwC9G3pxH7Fw58e+hj0GJcLSL+hWnFid2fiBimNc8=";
   };
 
   nativeBuildInputs = [
