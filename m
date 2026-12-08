From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] python3Packages.python-picnic-api2: 2.0.2 -> 2.0.4
Date: Tue, 08 Dec 2026 00:27:05 +0000
Message-ID: <599026.patch.f58079fd9155@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/f58079fd91556f5c1a68bdf3d86763dd68e5efe2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/codesalatdev/python-picnic-api/compare/v2.0.2...v2.0.4

Changelog: https://github.com/codesalatdev/python-picnic-api/releases/tag/v2.0.4
---
 .../development/python-modules/python-picnic-api2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-picnic-api2/default.nix b/pkgs/development/python-modules/python-picnic-api2/default.nix
index 02793fe59755..6b719d901588 100644
--- a/pkgs/development/python-modules/python-picnic-api2/default.nix
+++ b/pkgs/development/python-modules/python-picnic-api2/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-picnic-api2";
-  version = "2.0.2";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codesalatdev";
     repo = "python-picnic-api";
     tag = "v${version}";
-    hash = "sha256-K/om+IQMz5az9Aix/c0OejercbUHjE7O2sCE/y1mX7g=";
+    hash = "sha256-k84FTGUI3qtsBAALF1NEzKUK/UMWUxgLQ3accGim4kY=";
   };
 
   postPatch = lib.optionalString (pythonAtLeast "3.14") ''
