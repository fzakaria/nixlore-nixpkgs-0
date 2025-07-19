From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.versioningit: use gitMinimal
Date: Sat, 19 Jul 2025 08:53:36 +0000
Message-ID: <426610.patch.1adbdf6004ee@nixpkgs.nixlore.dev>
In-Reply-To: <426610@nixpkgs.nixlore.dev>
References: <426610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426610/commits/1adbdf6004ee13620d31f25b0d2f8a8483a6746a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/versioningit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
index 05dc14a79557..8461b0b5e691 100644
--- a/pkgs/development/python-modules/versioningit/default.nix
+++ b/pkgs/development/python-modules/versioningit/default.nix
@@ -13,7 +13,7 @@
   pytest-cov-stub,
   pytest-mock,
   setuptools,
-  git,
+  gitMinimal,
   mercurial,
 }:
 
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-mock
     setuptools
-    git
+    gitMinimal
     mercurial
   ];
 
