From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pluggy: 1.6.0 -> 1.7.0
Date: Sun, 25 Oct 2026 17:24:59 +0000
Message-ID: <578909.patch.fe4909ad88eb@nixpkgs.nixlore.dev>
In-Reply-To: <578909@nixpkgs.nixlore.dev>
References: <578909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578909/commits/fe4909ad88eb8d8e21e25af5bfdd5d1748f2c4e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pluggy/compare/1.6.0...1.7.0

Changelog: https://github.com/pytest-dev/pluggy/blob/refs/tags/1.7.0/CHANGELOG.rst
---
 pkgs/development/python-modules/pluggy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index 0a7eaabb2100..039c396cfda9 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pluggy";
-  version = "1.6.0";
+  version = "1.7.0";
 
   pyproject = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "pytest-dev";
     repo = "pluggy";
     tag = version;
-    hash = "sha256-pkQjPJuSASWmzwzp9H/UTJBQDr2r2RiofxpF135lAgc=";
+    hash = "sha256-wQr2dFG8gh58v9CbmNhLX3Znuj+JeBAm3SHXJXMztXA=";
   };
 
   build-system = [ setuptools-scm ];
