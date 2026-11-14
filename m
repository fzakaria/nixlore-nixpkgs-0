From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python3Packages.etesync: use peewee_3"
Date: Sat, 14 Nov 2026 21:05:58 +0000
Message-ID: <588347.patch.c32c48f7012a@nixpkgs.nixlore.dev>
In-Reply-To: <588347@nixpkgs.nixlore.dev>
References: <588347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588347/commits/c32c48f7012a017bd784efdb7b205e69dc567e85
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4f88c151dc883c7b72076ffefd2c04ba69db20da because
versioned attributes are not allowed in Python package `dependencies`.
---
 pkgs/development/python-modules/etesync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
index 5fcb16ba4085..cc21446ceeba 100644
--- a/pkgs/development/python-modules/etesync/default.nix
+++ b/pkgs/development/python-modules/etesync/default.nix
@@ -10,7 +10,7 @@
   idna,
   orderedmultidict,
   packaging,
-  peewee_3,
+  peewee,
   py,
   pyasn1,
   pycparser,
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     idna
     orderedmultidict
     packaging
-    peewee_3
+    peewee
     py
     pyasn1
     pycparser
