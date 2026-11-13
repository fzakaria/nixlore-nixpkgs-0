From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python3Packages.boto3-stubs: 1.44.1 -> 1.44.2
Date: Fri, 13 Nov 2026 10:14:28 +0000
Message-ID: <587596.patch.256b4b94a9de@nixpkgs.nixlore.dev>
In-Reply-To: <587596@nixpkgs.nixlore.dev>
References: <587596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587596/commits/256b4b94a9de52e390b7005c6db51b407b275632
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 4ed3ac0703a5..2e55aa296ddb 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.1";
+  version = "1.44.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-PIio0z5CPjGQES+uGHCBRLqG/Bb9nyKFwImSAI8j4yY=";
+    hash = "sha256-+Ph7sSUl7IIiEdXvof7RfZURY3fuupRA2zjWitowFZ0=";
   };
 
   build-system = [ setuptools ];
