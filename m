From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.mediapy: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:09:03 +0000
Message-ID: <591501.patch.51b3b1cb346b@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/51b3b1cb346bb6ff59bd088ba0b5a1f18c1f42a5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mediapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mediapy/default.nix b/pkgs/development/python-modules/mediapy/default.nix
index aca87a7276c9..52450cc6c17a 100644
--- a/pkgs/development/python-modules/mediapy/default.nix
+++ b/pkgs/development/python-modules/mediapy/default.nix
@@ -3,7 +3,7 @@
   bash,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   ipython,
   matplotlib,
   numpy,
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "/bin/bash" "${lib.getExe bash}"
   '';
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     ipython
