From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 4.25.2 -> 4.25.3
Date: Fri, 18 Sep 2026 08:41:36 +0000
Message-ID: <564486.patch.c4c096b70b72@nixpkgs.nixlore.dev>
In-Reply-To: <564486@nixpkgs.nixlore.dev>
References: <564486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564486/commits/c4c096b70b7287684fa9867baa8d15820e0e839d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v4.25.2...v4.25.3

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v4.25.3
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 41358f45d733..389a4488160a 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.25.2";
+  version = "4.25.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vDp2yihITycUt+orfZhTeM1iolDjqazBjn03e0txQdE=";
+    hash = "sha256-BlxlOegVi5V4XS1Mm52xpDvLoqCwC9IYEAkgNbTesfQ=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
