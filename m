From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.pytest-benchmark: remove xdist
Date: Tue, 05 Aug 2025 02:52:48 +0000
Message-ID: <431074.patch.7e0fe3a270f2@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/7e0fe3a270f2a2b21d4b3d05bbce355fcb327060
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes internal errors with pytest 8.4.
---
 pkgs/development/python-modules/pytest-benchmark/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
index 7fca87e44542..1b14abd0d189 100644
--- a/pkgs/development/python-modules/pytest-benchmark/default.nix
+++ b/pkgs/development/python-modules/pytest-benchmark/default.nix
@@ -12,7 +12,6 @@
   pygal,
   pytest,
   pytestCheckHook,
-  pytest-xdist,
   pythonAtLeast,
   pythonOlder,
   setuptools,
@@ -56,7 +55,6 @@ buildPythonPackage rec {
     mercurial
     nbmake
     pytestCheckHook
-    pytest-xdist
   ]
   ++ lib.flatten (lib.attrValues optional-dependencies);
 
