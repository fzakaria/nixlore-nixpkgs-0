From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] python3Packages.python-designateclient: 6.4.0 -> 7.0.0
Date: Fri, 30 Oct 2026 11:21:27 +0000
Message-ID: <580938.patch.2420471a63e0@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/2420471a63e097debfda5c985371a50afd983810
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-designateclient/compare/6.4.0...7.0.0
---
 .../python-modules/python-designateclient/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-designateclient/default.nix b/pkgs/development/python-modules/python-designateclient/default.nix
index f717a9b23c4c..a351b550b16f 100644
--- a/pkgs/development/python-modules/python-designateclient/default.nix
+++ b/pkgs/development/python-modules/python-designateclient/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-designateclient";
-  version = "6.4.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-designateclient";
     tag = finalAttrs.version;
-    hash = "sha256-OBvPdulj2lg2FCyMDOp1iw12MxLre0/jkMdc7syJatc=";
+    hash = "sha256-cqMtXbmDuAUvBoBAMsHTSgb1G1a/cUYAnt7g4umAXZM=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
