From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl9Packages.yajl-tcl: 1.8.1 -> 1.9.0
Date: Wed, 04 Nov 2026 16:36:12 +0000
Message-ID: <583228.patch.151a01ce5fec@nixpkgs.nixlore.dev>
In-Reply-To: <583228@nixpkgs.nixlore.dev>
References: <583228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583228/commits/151a01ce5fec3b22c7a8a0818f0c6ef3d04911ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
index 84b819f0607a..5ea8db90165d 100644
--- a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
@@ -9,13 +9,13 @@
 
 mkTclDerivation (finalAttrs: {
   pname = "yajl-tcl";
-  version = "1.8.1";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "yajl-tcl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MKm/cfZxPoxpsHuZf9qSXZXzdFbDb7IGeJgMHGh9bcE=";
+    hash = "sha256-lFnFOODnORNV5+rRgkRM3ZTtS41ZN36MgvGQRDHfHeg=";
   };
 
   nativeBuildInputs = [
