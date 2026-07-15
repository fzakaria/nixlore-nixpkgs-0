From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jaraco-net: drop superfluous dependency
Date: Wed, 15 Jul 2026 20:42:43 +0000
Message-ID: <542355.patch.0671a1d47773@nixpkgs.nixlore.dev>
In-Reply-To: <542355@nixpkgs.nixlore.dev>
References: <542355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542355/commits/0671a1d4777376953323867475c8c0e46a4aea1b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaraco-net/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-net/default.nix b/pkgs/development/python-modules/jaraco-net/default.nix
index fb194cae82b6..5936a0172405 100644
--- a/pkgs/development/python-modules/jaraco-net/default.nix
+++ b/pkgs/development/python-modules/jaraco-net/default.nix
@@ -25,7 +25,6 @@
   ifconfig-parser,
   pytestCheckHook,
   cherrypy,
-  importlib-resources,
   pyparsing,
   pytest-responses,
   net-tools,
@@ -74,7 +73,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     cherrypy
-    importlib-resources
     pyparsing
     pytest-responses
   ]
