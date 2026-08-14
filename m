From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.boto3-stubs: 1.43.69 -> 1.43.71
Date: Fri, 14 Aug 2026 06:01:45 +0000
Message-ID: <552531.patch.5c8429d4b0a9@nixpkgs.nixlore.dev>
In-Reply-To: <552531@nixpkgs.nixlore.dev>
References: <552531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552531/commits/5c8429d4b0a92f2dc1bde826537c8e842e172ec2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 5f21555752e6..8519edcec1bc 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.69";
+  version = "1.43.71";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-5JRLpmigWS8JhFJC5rToXEdqOcqu6NQ7TnzpYdb4hfg=";
+    hash = "sha256-qd3aQezs601Hiy3HeJuF+NMsBe9r/DpFr5SbW0iP+2A=";
   };
 
   build-system = [ setuptools ];
