From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.ssh2-python: 1.1.2.post1 -> 1.2.0.post1
Date: Sat, 14 Feb 2026 19:05:48 +0000
Message-ID: <490474.patch.69fca92a42e9@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/69fca92a42e916e08850bb1e7bca3dc407dfe202
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ParallelSSH/ssh2-python/blob/1.2.0.post1/Changelog.rst

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/ssh2-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssh2-python/default.nix b/pkgs/development/python-modules/ssh2-python/default.nix
index c52d4485ef90..3b7401dcf650 100644
--- a/pkgs/development/python-modules/ssh2-python/default.nix
+++ b/pkgs/development/python-modules/ssh2-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "ssh2-python";
-  version = "1.1.2.post1";
+  version = "1.2.0.post1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ParallelSSH";
     repo = "ssh2-python";
     tag = version;
-    hash = "sha256-LHIj0lSAMJ+tUvIyMl0xT/i0N4U+HbiiD62WIXzboMU=";
+    hash = "sha256-GhkVie+UPjM1C1Jb3/ef59kuJRYmIkauTCaoksqu1LM=";
   };
 
   build-system = [ setuptools ];
