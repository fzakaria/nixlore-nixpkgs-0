From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] python3Packages.preprocess-cancellation: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:59 +0000
Message-ID: <479910.patch.64ca2f48dd2d@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/64ca2f48dd2d04ef34604f5c9c3e969f0e87f6bf
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/preprocess-cancellation/default.nix          | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/preprocess-cancellation/default.nix b/pkgs/development/python-modules/preprocess-cancellation/default.nix
index 3c21dd84ec48..f19608992fe0 100644
--- a/pkgs/development/python-modules/preprocess-cancellation/default.nix
+++ b/pkgs/development/python-modules/preprocess-cancellation/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   poetry-core,
   shapely,
@@ -11,7 +10,6 @@
 buildPythonPackage rec {
   pname = "preprocess-cancellation";
   version = "0.2.1";
-  disabled = pythonOlder "3.6"; # >= 3.6
   pyproject = true;
 
   # No tests in PyPI
