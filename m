From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.pyemoncms: 0.1.2 -> 0.1.3
Date: Fri, 19 Sep 2025 23:49:56 +0000
Message-ID: <444469.patch.d0e0f63b7bcd@nixpkgs.nixlore.dev>
In-Reply-To: <444469@nixpkgs.nixlore.dev>
References: <444469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444469/commits/d0e0f63b7bcdcbe1b33a5d5fc533d84411d3457c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Open-Building-Management/pyemoncms/releases/tag/v0.1.3
---
 pkgs/development/python-modules/pyemoncms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyemoncms/default.nix b/pkgs/development/python-modules/pyemoncms/default.nix
index 8651b61f8863..d1faa4e4863f 100644
--- a/pkgs/development/python-modules/pyemoncms/default.nix
+++ b/pkgs/development/python-modules/pyemoncms/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyemoncms";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Open-Building-Management";
     repo = "pyemoncms";
     tag = "v${version}";
-    hash = "sha256-61i7VKmPSMUrUSgnDtKROdDdM0QDqOTsqnLjGLkgGII=";
+    hash = "sha256-Bvcnl3av9SF0CNUjg/QDdvENIEgPg26fAJ522jBrL7Q=";
   };
 
   build-system = [ setuptools ];
