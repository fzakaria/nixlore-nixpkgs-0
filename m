From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.boto3-stubs: 1.43.126 -> 1.43.127
Date: Tue, 10 Nov 2026 11:36:39 +0000
Message-ID: <586051.patch.10069a66dae5@nixpkgs.nixlore.dev>
In-Reply-To: <586051@nixpkgs.nixlore.dev>
References: <586051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586051/commits/10069a66dae5b1c88055fe1a5e9397cca7821b7b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 63babe9f13d5..6a889ff3b140 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.126";
+  version = "1.43.127";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-otjYReBK28YB/Q8Msk3o6nvHbvst3e/Qg+/ZAE9ay7w=";
+    hash = "sha256-VJFAelottjqb8oCRP5NrrjeXiRWGLH9I8Qp0SEQIvgo=";
   };
 
   build-system = [ setuptools ];
