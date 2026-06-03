From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fjaraskupan: 2.3.3 -> 2.3.4
Date: Wed, 03 Jun 2026 01:34:25 +0000
Message-ID: <527366.patch.ce23bbda263b@nixpkgs.nixlore.dev>
In-Reply-To: <527366@nixpkgs.nixlore.dev>
References: <527366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527366/commits/ce23bbda263bc575cc2cc8abc9c505f90dbcfc14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fjaraskupan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fjaraskupan/default.nix b/pkgs/development/python-modules/fjaraskupan/default.nix
index 35936627991b..1ac7c1960fdd 100644
--- a/pkgs/development/python-modules/fjaraskupan/default.nix
+++ b/pkgs/development/python-modules/fjaraskupan/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "fjaraskupan";
-  version = "2.3.3";
+  version = "2.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "fjaraskupan";
     tag = version;
-    hash = "sha256-xu5u3hvtD1gbN1f1UuxDQVIHF5pyCOWVwUq36vAgW/Y=";
+    hash = "sha256-0rJoUQYexB+4ehOXKa1aca401E7opDtdoBmIW/2uOOE=";
   };
 
   build-system = [ setuptools ];
