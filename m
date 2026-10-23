From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ical: 14.3.0 -> 14.3.1
Date: Fri, 23 Oct 2026 06:03:55 +0000
Message-ID: <577678.patch.2f88718f028c@nixpkgs.nixlore.dev>
In-Reply-To: <577678@nixpkgs.nixlore.dev>
References: <577678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577678/commits/2f88718f028cb94f3ebba623f2297ce46b00993c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/ical/compare/14.3.0...14.3.1

Changelog: https://github.com/allenporter/ical/releases/tag/14.3.1
---
 pkgs/development/python-modules/ical/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index fef6d62ba9c2..9d32a8c33a98 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ical";
-  version = "14.3.0";
+  version = "14.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "ical";
     tag = finalAttrs.version;
-    hash = "sha256-u7LaDj+ZcV3AUNInTTDHHfQmPjwBilyCZR/dXitreQs=";
+    hash = "sha256-PqFeb+dPKC3BhHHREjME9PRVz6fU4W3EFok90Z8ETWU=";
   };
 
   build-system = [ setuptools ];
@@ -53,11 +53,6 @@ buildPythonPackage (finalAttrs: {
 
   pytestFlags = [ "--benchmark-disable" ];
 
-  disabledTests = [
-    # snapshot mismatch
-    "test_from_ics"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "ical" ];
