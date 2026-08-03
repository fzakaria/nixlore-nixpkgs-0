From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.phonopy: 3.5.1 -> 4.4.0
Date: Mon, 03 Aug 2026 06:36:59 +0000
Message-ID: <548698.patch.58757bbe61cd@nixpkgs.nixlore.dev>
In-Reply-To: <548698@nixpkgs.nixlore.dev>
References: <548698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548698/commits/58757bbe61cd20bc614f4986862376c91ad5903d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: http://phonopy.github.io/phonopy/changelog.html
---
 pkgs/development/python-modules/phonopy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phonopy/default.nix b/pkgs/development/python-modules/phonopy/default.nix
index 1f3fd633936f..bb707cd2664a 100644
--- a/pkgs/development/python-modules/phonopy/default.nix
+++ b/pkgs/development/python-modules/phonopy/default.nix
@@ -15,6 +15,7 @@
   # dependencies
   h5py,
   matplotlib,
+  phonors,
   pyyaml,
   scipy,
   spglib,
@@ -25,15 +26,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phonopy";
-  version = "3.5.1";
+  version = "4.4.0";
   pyproject = true;
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "phonopy";
     repo = "phonopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P5anv0bg+L5dUdmZBECPNLa1AzjB782s8IfZCun7pN4=";
+    hash = "sha256-w31B4/o/lo/0LIfrn7DR2cJ2OY6Pfe4zAMgcQfJ2q1g=";
   };
 
   postPatch = ''
@@ -56,6 +58,7 @@ buildPythonPackage (finalAttrs: {
     matplotlib
     numpy
     pyyaml
+    phonors
     scipy
     spglib
     symfc
