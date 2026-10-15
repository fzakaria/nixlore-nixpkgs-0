From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] python3Packages.boto3-stubs: 1.43.113 -> 1.43.114
Date: Thu, 15 Oct 2026 13:52:22 +0000
Message-ID: <574463.patch.dd053551f294@nixpkgs.nixlore.dev>
In-Reply-To: <574463@nixpkgs.nixlore.dev>
References: <574463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574463/commits/dd053551f294b6daa4c344a423743811f930d57f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 78278c95506e..a5d1d29a5249 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.113";
+  version = "1.43.114";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-uUjX1mMLIHmMZWO49fbG6Ih+qvO0CjjcFzYdCmAKs0E=";
+    hash = "sha256-mHKaSqFooj4ny2hJCXmYfPfkhy30jHSA/UOZZ5ydy/g=";
   };
 
   build-system = [ setuptools ];
