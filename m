From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.simple-parsing: remove wrong orion test dep
Date: Wed, 22 Jul 2026 14:17:04 +0000
Message-ID: <544573.patch.65a1f405690a@nixpkgs.nixlore.dev>
In-Reply-To: <544573@nixpkgs.nixlore.dev>
References: <544573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544573/commits/65a1f405690ab5467a6c71e18fd520f37d371bfd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The orion removed is a GTK2 theme, while the intent was probably to
reference https://pypi.org/project/orion/. But the tests run fine
without that.
---
 pkgs/development/python-modules/simple-parsing/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
index ed6f60301656..115473b31b5c 100644
--- a/pkgs/development/python-modules/simple-parsing/default.nix
+++ b/pkgs/development/python-modules/simple-parsing/default.nix
@@ -20,7 +20,6 @@
   # tests
   matplotlib,
   numpy,
-  orion,
   pytest-benchmark,
   pytest-regressions,
   pytestCheckHook,
@@ -61,7 +60,6 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     matplotlib
     numpy
-    orion
     pytest-benchmark
     pytest-regressions
     pytestCheckHook
