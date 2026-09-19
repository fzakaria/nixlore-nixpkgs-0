From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinstaller: 6.22.2 -> 6.22.3
Date: Sat, 19 Sep 2026 21:32:58 +0000
Message-ID: <565053.patch.5886ee1551c1@nixpkgs.nixlore.dev>
In-Reply-To: <565053@nixpkgs.nixlore.dev>
References: <565053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565053/commits/5886ee1551c1f2d8a6a76f602edcd2dd00bc4838
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinstaller/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
index 71148df8d3c1..4af069e126af 100644
--- a/pkgs/development/python-modules/pyinstaller/default.nix
+++ b/pkgs/development/python-modules/pyinstaller/default.nix
@@ -24,12 +24,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyinstaller";
-  version = "6.22.2";
+  version = "6.22.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ibZaOtB9ndWDIlPje8RfMYctENf51cn9D91giKg4Kd0=";
+    hash = "sha256-BesvVhVQPnKTmnIk1otK/1csawQ47koX0KS0gfOZNi0=";
   };
 
   build-system = [ hatchling ];
