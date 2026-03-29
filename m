From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyblu: 2.0.5 -> 2.0.6
Date: Sun, 29 Mar 2026 17:27:59 +0000
Message-ID: <504758.patch.0ac6e5343efa@nixpkgs.nixlore.dev>
In-Reply-To: <504758@nixpkgs.nixlore.dev>
References: <504758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504758/commits/0ac6e5343efa2b71937f88e360af3c151605e684
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LouisChrist/pyblu/compare/v2.0.5...v2.0.6

Changelog: https://github.com/LouisChrist/pyblu/releases/tag/v2.0.6
---
 pkgs/development/python-modules/pyblu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index 4894ed593025..baa7ff79bd63 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyblu";
-  version = "2.0.5";
+  version = "2.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LouisChrist";
     repo = "pyblu";
     tag = "v${version}";
-    hash = "sha256-Cmc0GXucoSSBWii+Xkx2jhG81kO+UeQUX3fKHUgLNS4=";
+    hash = "sha256-qLB9o40tRYgmbYJEEx8r3SodH1hB8MM4yLXbdKIs/xA=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
