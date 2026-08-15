From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.boto3-stubs: 1.43.71 -> 1.43.72
Date: Sat, 15 Aug 2026 09:07:21 +0000
Message-ID: <552919.patch.d47a77dc5385@nixpkgs.nixlore.dev>
In-Reply-To: <552919@nixpkgs.nixlore.dev>
References: <552919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552919/commits/d47a77dc53850d44506c2758f5669a542f7bc08d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 8519edcec1bc..65a52d764c3b 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.71";
+  version = "1.43.72";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-qd3aQezs601Hiy3HeJuF+NMsBe9r/DpFr5SbW0iP+2A=";
+    hash = "sha256-yuwRBavw54+bLbXdPDZM4QwoPVoSjGlmXbQoxwXQjz8=";
   };
 
   build-system = [ setuptools ];
