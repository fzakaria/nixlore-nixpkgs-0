From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.aws-xray-sdk: pin to pytest 9.1
Date: Tue, 17 Nov 2026 09:43:27 +0000
Message-ID: <589427.patch.5ada3ace64ee@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/5ada3ace64ee283ba19f3a864eac1b4d12cb89af
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'...
---
 pkgs/development/python-modules/aws-xray-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-xray-sdk/default.nix b/pkgs/development/python-modules/aws-xray-sdk/default.nix
index 39792cb67089..fdb66fd6bdfc 100644
--- a/pkgs/development/python-modules/aws-xray-sdk/default.nix
+++ b/pkgs/development/python-modules/aws-xray-sdk/default.nix
@@ -11,7 +11,7 @@
   pymysql,
   pytest-asyncio_0,
   pynamodb,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   requests,
   setuptools,
   sqlalchemy,
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     pymysql
     pynamodb
     pytest-asyncio_0
-    pytestCheckHook
+    pytest9_1CheckHook
     sqlalchemy
     webtest
   ];
