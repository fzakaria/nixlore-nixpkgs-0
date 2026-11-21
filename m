From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.encutils: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:08:14 +0000
Message-ID: <591501.patch.efe859f7f375@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/efe859f7f3750e0d781434b93a96f9e73336be94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/encutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/encutils/default.nix b/pkgs/development/python-modules/encutils/default.nix
index 84b77e0f840e..5a81ad12e818 100644
--- a/pkgs/development/python-modules/encutils/default.nix
+++ b/pkgs/development/python-modules/encutils/default.nix
@@ -2,7 +2,7 @@
   buildPythonPackage,
   chardet,
   fetchPypi,
-  flit-core,
+  flit-core_3,
   lib,
   pytestCheckHook,
 }:
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   # expect chardet.detect to return None
   patches = [ ./chardet6-compat.patch ];
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     chardet
