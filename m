From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lektricowifi: 0.1 -> 0.2
Date: Tue, 24 Nov 2026 23:07:34 +0000
Message-ID: <592728.patch.31f8ef383db2@nixpkgs.nixlore.dev>
In-Reply-To: <592728@nixpkgs.nixlore.dev>
References: <592728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592728/commits/31f8ef383db2130f95e508df52b2c0cc0bcc0b3a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lektrico/lektricowifi/compare/v.0.1...v.0.2
---
 pkgs/development/python-modules/lektricowifi/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lektricowifi/default.nix b/pkgs/development/python-modules/lektricowifi/default.nix
index b50b1e63ed33..6b7ad067ca10 100644
--- a/pkgs/development/python-modules/lektricowifi/default.nix
+++ b/pkgs/development/python-modules/lektricowifi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "lektricowifi";
-  version = "0.1";
+  version = "0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lektrico";
     repo = "lektricowifi";
     tag = "v.${version}";
-    hash = "sha256-GkRZ+fBjLtiZ3dPsn/xeJ7c0cVMY6SHIs+wqhmXXOTk=";
+    hash = "sha256-lAncBgk0/j35NthaOc9ZMrmRkBtiqELYyPA5Tvju8c8=";
   };
 
   build-system = [ setuptools ];
@@ -41,9 +41,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # AttributeError: type object 'InfoForCharger' has no attribute 'from_dict'
-  doCheck = false;
-
   meta = {
     description = "Communication with Lektrico's chargers";
     homepage = "https://github.com/Lektrico/lektricowifi";
