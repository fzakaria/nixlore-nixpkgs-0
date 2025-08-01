From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyemoncms: 0.1.1 -> 0.1.2
Date: Fri, 01 Aug 2025 15:29:30 +0000
Message-ID: <430147.patch.f04ae2f0a89d@nixpkgs.nixlore.dev>
In-Reply-To: <430147@nixpkgs.nixlore.dev>
References: <430147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430147/commits/f04ae2f0a89da5ba14a0d113fa9741ab7fcc5f3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyemoncms/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyemoncms/default.nix b/pkgs/development/python-modules/pyemoncms/default.nix
index 9916a440c04e..8651b61f8863 100644
--- a/pkgs/development/python-modules/pyemoncms/default.nix
+++ b/pkgs/development/python-modules/pyemoncms/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyemoncms";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Open-Building-Management";
     repo = "pyemoncms";
     tag = "v${version}";
-    hash = "sha256-IBrYys0i9pTAw9ul8bqni0H3KNSvKQYNU6D4OSfR6ZE=";
+    hash = "sha256-61i7VKmPSMUrUSgnDtKROdDdM0QDqOTsqnLjGLkgGII=";
   };
 
   build-system = [ setuptools ];
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/Open-Building-Management/pyemoncms/releases/tag/v${version}";
+    changelog = "https://github.com/Open-Building-Management/pyemoncms/releases/tag/${src.tag}";
     description = "Python library for emoncms API";
     homepage = "https://github.com/Open-Building-Management/pyemoncms";
     license = lib.licenses.mit;
