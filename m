From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.lightning: cleanup
Date: Sun, 02 Nov 2025 15:28:58 +0000
Message-ID: <457825.patch.ea8dce45ea65@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/ea8dce45ea650564ca768c82d71009c7d2620314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lightning/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lightning/default.nix b/pkgs/development/python-modules/lightning/default.nix
index e3a096c9163b..7d2bf3cd046a 100644
--- a/pkgs/development/python-modules/lightning/default.nix
+++ b/pkgs/development/python-modules/lightning/default.nix
@@ -1,10 +1,5 @@
 {
-  lib,
   buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
 
   # dependencies
   pytorch-lightning,
@@ -32,7 +27,7 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
-  # Some packages are not in NixPkgs; other tests try to build distributed
+  # Some packages are not in nixpkgs; other tests try to build distributed
   # models, which doesn't work in the sandbox.
   doCheck = false;
 
