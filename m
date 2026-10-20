From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] python3Packages.boto3-stubs: 1.43.114 -> 1.43.115
Date: Tue, 20 Oct 2026 17:27:41 +0000
Message-ID: <576482.patch.9ca9dc6b5778@nixpkgs.nixlore.dev>
In-Reply-To: <576482@nixpkgs.nixlore.dev>
References: <576482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576482/commits/9ca9dc6b577843f28a410a789c11181e846286a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index a5d1d29a5249..5e188dd2e837 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.114";
+  version = "1.43.115";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-mHKaSqFooj4ny2hJCXmYfPfkhy30jHSA/UOZZ5ydy/g=";
+    hash = "sha256-dxK78CHDkfjI1McgndwfAYtKNio1cyBYOSlxp+kDr4c=";
   };
 
   build-system = [ setuptools ];
