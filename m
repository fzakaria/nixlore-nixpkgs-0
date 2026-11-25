From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.geoarrow-pandas: point to correct tag and fix version number
Date: Wed, 25 Nov 2026 16:40:11 +0000
Message-ID: <593151.patch.a34e5bb4bc26@nixpkgs.nixlore.dev>
In-Reply-To: <593151@nixpkgs.nixlore.dev>
References: <593151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593151/commits/a34e5bb4bc26b72a3d3f08316db5fa22944a562a
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoarrow-pandas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-pandas/default.nix b/pkgs/development/python-modules/geoarrow-pandas/default.nix
index e0753524a633..7c3fe616e26b 100644
--- a/pkgs/development/python-modules/geoarrow-pandas/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pandas/default.nix
@@ -11,13 +11,13 @@
 }:
 buildPythonPackage rec {
   pname = "geoarrow-pandas";
-  version = "0.3.0";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "geoarrow-python";
     owner = "geoarrow";
-    tag = "geoarrow-types-${version}";
+    tag = "geoarrow-pandas-${version}";
     hash = "sha256-ciElwh94ukFyFdOBuQWyOUVpn4jBM1RKfxiBCcM+nmE=";
   };
 
