From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] python3Packages.boto3-stubs: 1.43.112 -> 1.43.113
Date: Thu, 15 Oct 2026 13:52:11 +0000
Message-ID: <574463.patch.220fef7a942f@nixpkgs.nixlore.dev>
In-Reply-To: <574463@nixpkgs.nixlore.dev>
References: <574463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574463/commits/220fef7a942fbabe7afbbd6a8eb641de7ab9093f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index d59e9dc7991c..78278c95506e 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.112";
+  version = "1.43.113";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-Gfn/7apdHO8u3AxGtRMkK4WccyyJd1fklhbPey3HYyM=";
+    hash = "sha256-uUjX1mMLIHmMZWO49fbG6Ih+qvO0CjjcFzYdCmAKs0E=";
   };
 
   build-system = [ setuptools ];
