From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.cot: fix build
Date: Thu, 27 Aug 2026 13:14:12 +0000
Message-ID: <557047.patch.0666a6603fbe@nixpkgs.nixlore.dev>
In-Reply-To: <557047@nixpkgs.nixlore.dev>
References: <557047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557047/commits/0666a6603fbe177a4221f4ca6402578789dfce28
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cot/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index a7c9a75dbfe2..23880cd3a367 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -12,6 +12,7 @@
   requests,
   distutils,
   setuptools,
+  standard-pkg-resources,
   stdenv,
   verboselogs,
   versioneer,
@@ -37,9 +38,9 @@ buildPythonPackage rec {
     distutils
     pyvmomi
     requests
+    standard-pkg-resources
     verboselogs
     pyopenssl
-    setuptools
   ];
 
   nativeCheckInputs = [
