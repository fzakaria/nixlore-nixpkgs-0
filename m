From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.boto3-stubs: 1.43.90 -> 1.43.91
Date: Thu, 10 Sep 2026 08:48:59 +0000
Message-ID: <561849.patch.c0a7c390ddd0@nixpkgs.nixlore.dev>
In-Reply-To: <561849@nixpkgs.nixlore.dev>
References: <561849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561849/commits/c0a7c390ddd0e453ed0e65670e9641153faae919
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index b2fd80029f80..fbbce295b605 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.90";
+  version = "1.43.91";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-/8pBa8I6MV0qDncEAbE9NJ2bec8w2PddAXaOny/aSBI=";
+    hash = "sha256-fpsXQ9VYhVsanI9vz+0dxN+1mnhDq8bkwlUT6GofNEE=";
   };
 
   build-system = [ setuptools ];
