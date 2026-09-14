From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyramid-chameleon: use setuptools_80
Date: Mon, 14 Sep 2026 07:12:44 +0000
Message-ID: <563117.patch.49f2183f86d8@nixpkgs.nixlore.dev>
In-Reply-To: <563117@nixpkgs.nixlore.dev>
References: <563117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563117/commits/49f2183f86d83e5d813180df0312555152a7520d
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyramid-chameleon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid-chameleon/default.nix b/pkgs/development/python-modules/pyramid-chameleon/default.nix
index f6770c5fd985..e62c51525ce4 100644
--- a/pkgs/development/python-modules/pyramid-chameleon/default.nix
+++ b/pkgs/development/python-modules/pyramid-chameleon/default.nix
@@ -6,7 +6,7 @@
   fetchPypi,
   pyramid,
   pytestCheckHook,
-  setuptools,
+  setuptools_80,
   zope-interface,
 }:
 
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     chameleon
     pyramid
-    setuptools
+    setuptools_80
     zope-interface
   ];
 
