From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.python-neutronclient: 11.4.0 -> 11.6.0
Date: Wed, 23 Jul 2025 20:31:08 +0000
Message-ID: <427857.patch.44e38556981f@nixpkgs.nixlore.dev>
In-Reply-To: <427857@nixpkgs.nixlore.dev>
References: <427857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427857/commits/44e38556981f80721f3c59abdbbf2da97589eebb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-neutronclient/compare/11.4.0...11.6.0
---
 .../python-modules/python-neutronclient/default.nix      | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
index 155a26d64b71..9124ab84071e 100644
--- a/pkgs/development/python-modules/python-neutronclient/default.nix
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -24,7 +24,6 @@
   oslotest,
   osprofiler,
   python-openstackclient,
-  subunit,
   requests-mock,
   stestr,
   testtools,
@@ -34,12 +33,13 @@
 
 buildPythonPackage rec {
   pname = "python-neutronclient";
-  version = "11.4.0";
+  version = "11.6.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-h0Ehk2Lkv5wuQ/LmyuTUmR7Y+d+QY/Q0CKC2WLA9YuI=";
+    pname = "python_neutronclient";
+    inherit version;
+    hash = "sha256-PGlYCI0YyGdqEKv52UuNvxqYR0HLuYhVTyFogHl+By8=";
   };
 
   build-system = [
@@ -69,7 +69,6 @@ buildPythonPackage rec {
     oslotest
     osprofiler
     python-openstackclient
-    subunit
     requests-mock
     stestr
     testtools
