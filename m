From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.posthog: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:09:29 +0000
Message-ID: <591501.patch.1d5d5526ea97@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/1d5d5526ea97f2bd08056e2e66e3bd1380e19f3c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'...
---
 pkgs/development/python-modules/posthog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index ccb12451c603..7d6a898e024b 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -32,7 +32,7 @@
   parameterized,
   pytest-asyncio,
   pytest-bdd,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   zstandard,
 }:
 
@@ -77,7 +77,7 @@ buildPythonPackage (finalAttrs: {
     parameterized
     pytest-asyncio
     pytest-bdd
-    pytestCheckHook
+    pytest9_1CheckHook
     zstandard
   ];
 
