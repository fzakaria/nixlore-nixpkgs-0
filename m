From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.boto3-stubs: 1.44.11 -> 1.44.12
Date: Thu, 26 Nov 2026 19:57:12 +0000
Message-ID: <593802.patch.c7fa1837fabe@nixpkgs.nixlore.dev>
In-Reply-To: <593802@nixpkgs.nixlore.dev>
References: <593802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593802/commits/c7fa1837fabec581214ac343684a15f5abaea9ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index a46870edacbb..fe79c46efaa6 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.11";
+  version = "1.44.12";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-juT9aLWtc5fp0RApD0/S6RhUnT09ZkqRTmWSZsBgTnU=";
+    hash = "sha256-qf9hYYVquSWK2MH6oxEpUaU7Aop7NoWMZSBHw78iAME=";
   };
 
   build-system = [ setuptools ];
