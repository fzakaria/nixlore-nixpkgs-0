From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-s3transfer: 0.19.2 -> 0.19.3
Date: Sat, 24 Oct 2026 19:51:04 +0000
Message-ID: <578470.patch.92de441e2a2a@nixpkgs.nixlore.dev>
In-Reply-To: <578470@nixpkgs.nixlore.dev>
References: <578470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578470/commits/92de441e2a2ac55a0b5e42d37261a9ed74eae1b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-s3transfer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-s3transfer/default.nix b/pkgs/development/python-modules/types-s3transfer/default.nix
index 8b07e54fa7b6..3ef123f2156a 100644
--- a/pkgs/development/python-modules/types-s3transfer/default.nix
+++ b/pkgs/development/python-modules/types-s3transfer/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-s3transfer";
-  version = "0.19.2";
+  version = "0.19.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_s3transfer";
     inherit version;
-    hash = "sha256-KnioBsCbEfxtWXVkAq3ia0m5OoWsbyCaOeJJghHGpBs=";
+    hash = "sha256-mUIu8Cil+FTNktHnLPQgi9BWn2ioeTbKAvufkaaM3NM=";
   };
 
   build-system = [ setuptools ];
