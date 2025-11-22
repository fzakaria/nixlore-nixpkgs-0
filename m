From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gwcs: remove disabled
Date: Sat, 22 Nov 2025 08:53:46 +0000
Message-ID: <463950.patch.23f9d2d9fc8b@nixpkgs.nixlore.dev>
In-Reply-To: <463950@nixpkgs.nixlore.dev>
References: <463950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463950/commits/23f9d2d9fc8bcf9e445a73380ec5de6312f9a746
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gwcs/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index 5e1d9281336e..540a326a23f7 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -9,7 +9,6 @@
   numpy,
   pytest-astropy,
   pytestCheckHook,
-  pythonOlder,
   scipy,
   setuptools-scm,
   setuptools,
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "0.26.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "spacetelescope";
     repo = "gwcs";
