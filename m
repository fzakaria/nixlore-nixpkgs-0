From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] python3Packages.boto3-stubs: 1.43.115 -> 1.43.116
Date: Wed, 21 Oct 2026 09:29:28 +0000
Message-ID: <576752.patch.55164e5fd160@nixpkgs.nixlore.dev>
In-Reply-To: <576752@nixpkgs.nixlore.dev>
References: <576752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576752/commits/55164e5fd1607efd0c64fa93b37188ec2cf60c43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 5e188dd2e837..e760dd64063e 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.115";
+  version = "1.43.116";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-dxK78CHDkfjI1McgndwfAYtKNio1cyBYOSlxp+kDr4c=";
+    hash = "sha256-TSXP/nmcSHWLqwChebc0DTXdHHNIfiiUIwmbrkJtNI0=";
   };
 
   build-system = [ setuptools ];
