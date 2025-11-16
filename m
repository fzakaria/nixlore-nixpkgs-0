From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boto3-stubs: 1.40.73 -> 1.40.74
Date: Sun, 16 Nov 2025 11:51:18 +0000
Message-ID: <462206.patch.a68f61886110@nixpkgs.nixlore.dev>
In-Reply-To: <462206@nixpkgs.nixlore.dev>
References: <462206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462206/commits/a68f61886110a1ac3be983dc62574caab077a2b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index f750d6554fb8..c29c2d873d6d 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.40.73";
+  version = "1.40.74";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-/WI+/g1Hl3Hc0RXbYXPx3Z4yHPhn7xY4F3woKFGaeKk=";
+    hash = "sha256-qhTTNF68gcinpaIA5ec2/2iF43k7scbBM8E7Ot7197o=";
   };
 
   build-system = [ setuptools ];
