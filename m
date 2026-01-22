From: "Stefan Visser" <stefan.visser@apm-ecampus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tinycss2: 1.4.0 -> 1.5.1
Date: Thu, 22 Jan 2026 08:30:44 +0000
Message-ID: <482601.patch.29b651a5200c@nixpkgs.nixlore.dev>
In-Reply-To: <482601@nixpkgs.nixlore.dev>
References: <482601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482601/commits/29b651a5200ce48c76d877bd49abf316a4e52bd6
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/Kozea/tinycss2/releases/tag/v1.5.1
Changelog: https://github.com/Kozea/tinycss2/compare/v1.4.0...v1.5.1

(cherry picked from commit d1ce5aaadfd4539bcedaa8542d6ec202458ca686)
---
 pkgs/development/python-modules/tinycss2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
index 6a7129ad759e..cc249b85ffde 100644
--- a/pkgs/development/python-modules/tinycss2/default.nix
+++ b/pkgs/development/python-modules/tinycss2/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "tinycss2";
-  version = "1.4.0";
+  version = "1.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     tag = "v${version}";
     # for tests
     fetchSubmodules = true;
-    hash = "sha256-GVymUobWAE0YS65lti9dXRIIGpx0YkwF/vSb3y7cpYY=";
+    hash = "sha256-ZVmdHrqfF5fvBvHLaG2B4m1zek4wfEYArkntWzOqhfM=";
   };
 
   build-system = [ flit-core ];
