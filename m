From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.pylama: pin to setuptools_80"
Date: Sun, 12 Jul 2026 19:50:45 +0000
Message-ID: <541165.patch.833c3c1f7bda@nixpkgs.nixlore.dev>
In-Reply-To: <541165@nixpkgs.nixlore.dev>
References: <541165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541165/commits/833c3c1f7bda8ef1799788d81e47a645d8f0bb8b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8ea0b4f2556c15e9736c87e5bb9862f161986b4b because
versioned attributes may not be propagated.
---
 pkgs/development/python-modules/pylama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index 5349ee627470..ed1a787eb7a1 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -11,7 +11,7 @@
   pydocstyle,
   pyflakes,
   vulture,
-  setuptools_80,
+  setuptools,
   pylint,
   pytestCheckHook,
 }:
@@ -43,7 +43,7 @@ let
       pycodestyle
       pydocstyle
       pyflakes
-      setuptools_80
+      setuptools
       vulture
     ];
 
