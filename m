From: "whoomee" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.price-parser: fix build-system
Date: Tue, 24 Feb 2026 17:07:42 +0000
Message-ID: <493714.patch.29381e4777c7@nixpkgs.nixlore.dev>
In-Reply-To: <493714@nixpkgs.nixlore.dev>
References: <493714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493714/commits/29381e4777c7c2d9c043ce311a0ba2d3bdbafa99
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/price-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/price-parser/default.nix b/pkgs/development/python-modules/price-parser/default.nix
index 4b9b5b1ca7b0..ea5066b7ad5d 100644
--- a/pkgs/development/python-modules/price-parser/default.nix
+++ b/pkgs/development/python-modules/price-parser/default.nix
@@ -2,9 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   gitUpdater,
   pytestCheckHook,
-  setuptools,
   pytest-cov-stub,
   attrs,
 }:
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     hash = "sha256-1aMWRyrmvilON+crWibrREIN2Rf3hCzewI+vmRppvrg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ attrs ];
 
