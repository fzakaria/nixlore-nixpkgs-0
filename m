From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-bsblan: 3.1.1 -> 3.1.4
Date: Mon, 29 Dec 2025 12:53:27 +0000
Message-ID: <475034.patch.7e65d48f1beb@nixpkgs.nixlore.dev>
In-Reply-To: <475034@nixpkgs.nixlore.dev>
References: <475034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475034/commits/7e65d48f1beb1bcdc4e75c5b18879996606404fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/liudger/python-bsblan/releases/tag/v3.1.4
---
 pkgs/development/python-modules/python-bsblan/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
index 38ffcdaf1155..6764fe60f377 100644
--- a/pkgs/development/python-modules/python-bsblan/default.nix
+++ b/pkgs/development/python-modules/python-bsblan/default.nix
@@ -13,20 +13,21 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
+  pytest-xdist,
   pytestCheckHook,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "python-bsblan";
-  version = "3.1.1";
+  version = "3.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "liudger";
     repo = "python-bsblan";
     tag = "v${version}";
-    hash = "sha256-U/JlwJoNlRUm7gMEw5AHuazl+qXeF+pnqfICbVuvnQQ=";
+    hash = "sha256-P063G4YD4IlNP0ezYGhELjK4AKFQ4wPXFhgYb9OjRf0=";
   };
 
   postPatch = ''
@@ -52,6 +53,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytest-mock
+    pytest-xdist
     pytestCheckHook
   ];
 
