From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.seekpath: fix build
Date: Thu, 19 Mar 2026 21:46:17 +0000
Message-ID: <501433.patch.e7f3b4c44869@nixpkgs.nixlore.dev>
In-Reply-To: <501433@nixpkgs.nixlore.dev>
References: <501433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501433/commits/e7f3b4c44869df057032d9ea265bd60aadf131cf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/seekpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index 0c06dd06c405..45b2b2eef4a0 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  flit-core,
   numpy,
   scipy,
   spglib,
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   env.LC_ALL = "en_US.utf-8";
 
-  build-system = [ setuptools ];
+  build-system = [ flit-core ];
 
   dependencies = [
     numpy
