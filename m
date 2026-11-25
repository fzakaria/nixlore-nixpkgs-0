From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.geoarrow-types: 0.3.0 -> 0.4.1
Date: Wed, 25 Nov 2026 16:40:13 +0000
Message-ID: <593151.patch.b739a007faa0@nixpkgs.nixlore.dev>
In-Reply-To: <593151@nixpkgs.nixlore.dev>
References: <593151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593151/commits/b739a007faa0d166a38831f816cd6d7172953ab6
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoarrow-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-types/default.nix b/pkgs/development/python-modules/geoarrow-types/default.nix
index 75bb2a0ed51e..e1e774820a90 100644
--- a/pkgs/development/python-modules/geoarrow-types/default.nix
+++ b/pkgs/development/python-modules/geoarrow-types/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "geoarrow-types";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "geoarrow-python";
     owner = "geoarrow";
     tag = "geoarrow-types-${version}";
-    hash = "sha256-ciElwh94ukFyFdOBuQWyOUVpn4jBM1RKfxiBCcM+nmE=";
+    hash = "sha256-b9nFl866x7PGPYihiYYJoIO8dJ+DgI7gxDbsaJTN6Lc=";
   };
 
   sourceRoot = "${src.name}/geoarrow-types";
