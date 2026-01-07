From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ipython: 9.7.0 -> 9.9.0
Date: Wed, 07 Jan 2026 21:49:44 +0000
Message-ID: <477880.patch.c9011a737d66@nixpkgs.nixlore.dev>
In-Reply-To: <477880@nixpkgs.nixlore.dev>
References: <477880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477880/commits/c9011a737d66d88f7cef39568d0c20a071d38660
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index f92475f19fe1..30c3a0a50f47 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "ipython";
-  version = "9.7.0";
+  version = "9.9.0";
   outputs = [
     "out"
     "man"
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-X23ojJBaVmxqnWxACo/tVKY44fdUPReq4lURMyFrHk4=";
+    hash = "sha256-SPvtGy3l4scXfu+hRKun/LgtrFFPCbV+KsnaNN21QiA=";
   };
 
   build-system = [ setuptools ];
