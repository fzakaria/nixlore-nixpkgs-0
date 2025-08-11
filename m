From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/84] python313Packages.gwcs: 0.25.1 -> 0.25.2
Date: Mon, 11 Aug 2025 07:14:12 +0000
Message-ID: <432727.patch.f220acccf410@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/f220acccf4109185a29d444642e62d926f7d4889
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spacetelescope/gwcs/compare/refs/tags/0.25.1...refs/tags/0.25.2

Changelog: https://github.com/spacetelescope/gwcs/blob/0.25.2/CHANGES.rst
---
 pkgs/development/python-modules/gwcs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index 58359d328efb..7d73a5aa4ce5 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "gwcs";
-  version = "0.25.1";
+  version = "0.25.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "spacetelescope";
     repo = "gwcs";
     tag = version;
-    hash = "sha256-jGO3/qFNL8aovlU/jXIZpk2GHmwZ+o8tSSqnPHgtFqU=";
+    hash = "sha256-Pj/Ly/qMJdhdY8C/ZPaEV+hsYEh//ARvHitvlkjI8sM=";
   };
 
   build-system = [
