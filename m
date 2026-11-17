From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.backoff: 2.2.1 -> 2.2.1
Date: Tue, 17 Nov 2026 09:42:48 +0000
Message-ID: <589427.patch.32c3b7466468@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/32c3b74664680d7bff8b79020f2874a0f1e78723
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/litl/backoff/compare/v2.2.1...v2.2.1
---
 pkgs/development/python-modules/backoff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backoff/default.nix b/pkgs/development/python-modules/backoff/default.nix
index 95653217decd..b186f3c70628 100644
--- a/pkgs/development/python-modules/backoff/default.nix
+++ b/pkgs/development/python-modules/backoff/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytest-asyncio_0,
   responses,
 }:
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio_0
-    pytestCheckHook
+    pytest9_1CheckHook
     responses
   ];
 
