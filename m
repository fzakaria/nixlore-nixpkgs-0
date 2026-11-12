From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] python3Packages.boto3-stubs: 1.44.0 -> 1.44.1
Date: Thu, 12 Nov 2026 07:12:41 +0000
Message-ID: <587053.patch.b3b48ebdf229@nixpkgs.nixlore.dev>
In-Reply-To: <587053@nixpkgs.nixlore.dev>
References: <587053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587053/commits/b3b48ebdf22953b747115531f0917f7b4a043557
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index efe565d4a4ce..4ed3ac0703a5 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.0";
+  version = "1.44.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-7XDWAnn5rzVdYja4uP5CZkwO5FrwvnA+QtmxoxI/Zmc=";
+    hash = "sha256-PIio0z5CPjGQES+uGHCBRLqG/Bb9nyKFwImSAI8j4yY=";
   };
 
   build-system = [ setuptools ];
