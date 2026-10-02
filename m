From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geoarrow-types: 0.3.0 -> 0.4.1
Date: Fri, 02 Oct 2026 10:21:03 +0000
Message-ID: <569392.patch.0abdcf412d43@nixpkgs.nixlore.dev>
In-Reply-To: <569392@nixpkgs.nixlore.dev>
References: <569392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569392/commits/0abdcf412d4312fc8ad62f9b7947c886826ae731
X-GitHub-Login: r-ryantm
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
