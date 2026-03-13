From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python314Packages.boto3-stubs: 1.42.65 -> 1.42.66
Date: Fri, 13 Mar 2026 12:24:18 +0000
Message-ID: <499536.patch.ff6d82989f30@nixpkgs.nixlore.dev>
In-Reply-To: <499536@nixpkgs.nixlore.dev>
References: <499536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499536/commits/ff6d82989f30bb1daa493b05ac6fd4667f0a4b84
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index df43a4ad66c5..0d835874d968 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.42.65";
+  version = "1.42.66";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-ATvLHwO/honVPvJMLaXOQwo6KYgT/fwk6oHKypN5UsE=";
+    hash = "sha256-EPvsuR6qc8lxfKPfuoLqAAkLSCXUUHwK8ZfY4ku0rFE=";
   };
 
   build-system = [ setuptools ];
