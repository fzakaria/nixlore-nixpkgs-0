From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python3Packages.pylion: update src to use github
Date: Mon, 15 Dec 2025 23:15:35 +0000
Message-ID: <471180.patch.9ffe03917b8d@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/9ffe03917b8d4dbe312560f4b58efe2ccf96654b
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylion/default.nix b/pkgs/development/python-modules/pylion/default.nix
index f93a6078a364..a1c431c09996 100644
--- a/pkgs/development/python-modules/pylion/default.nix
+++ b/pkgs/development/python-modules/pylion/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromBitbucket,
+  fetchFromGitHub,
   h5py,
   termcolor,
   pexpect,
@@ -15,7 +15,7 @@ buildPythonPackage {
   version = "0.5.3";
   format = "setuptools";
 
-  src = fetchFromBitbucket {
+  src = fetchFromGitHub {
     owner = "dtrypogeorgos";
     repo = "pylion";
     # Version is set in setup.cfg, but not in a git tag / bitbucket release
@@ -49,7 +49,7 @@ buildPythonPackage {
 
   meta = {
     description = "LAMMPS wrapper for molecular dynamics simulations of trapped ions";
-    homepage = "https://bitbucket.org/dtrypogeorgos/pylion";
+    homepage = "https://github.com/dtrypogeorgos/pylion";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
