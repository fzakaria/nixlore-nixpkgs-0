From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.handy-archives: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:08:01 +0000
Message-ID: <591501.patch.80fefe5a7df1@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/80fefe5a7df17f75693e42cb0bbd322fa306c6c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/handy-archives/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/handy-archives/default.nix b/pkgs/development/python-modules/handy-archives/default.nix
index 743c25185d46..f4425031aa15 100644
--- a/pkgs/development/python-modules/handy-archives/default.nix
+++ b/pkgs/development/python-modules/handy-archives/default.nix
@@ -2,7 +2,7 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  flit-core,
+  flit-core_3,
 }:
 buildPythonPackage rec {
   pname = "handy-archives";
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     hash = "sha256-+6IRAf2eKdXjtygjJhqq4GuTUGhvDSBneG1k3Oc+s/Y=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
   ];
