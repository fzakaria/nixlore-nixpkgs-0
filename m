From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.pysmhi: 1.1.0 -> 2.0.0
Date: Fri, 03 Apr 2026 22:52:40 +0000
Message-ID: <506428.patch.5ee698b3add2@nixpkgs.nixlore.dev>
In-Reply-To: <506428@nixpkgs.nixlore.dev>
References: <506428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506428/commits/5ee698b3add20ef6e076fc037449d404b5fdc906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gjohansson-ST/pysmhi/compare/v1.1.0...v2.0.0

Changelog: https://github.com/gjohansson-ST/pysmhi/releases/tag/v2.0.0
---
 pkgs/development/python-modules/pysmhi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmhi/default.nix b/pkgs/development/python-modules/pysmhi/default.nix
index 9427b8ca00a8..2a7cc8700758 100644
--- a/pkgs/development/python-modules/pysmhi/default.nix
+++ b/pkgs/development/python-modules/pysmhi/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pysmhi";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gjohansson-ST";
     repo = "pysmhi";
     tag = "v${version}";
-    hash = "sha256-n2eDQ9fbELGvO/SYqdrwT+lZNIZs5GgihmrimvI3a1w=";
+    hash = "sha256-9t/mhmQfNwuX2QVS1OOeKZOARXK9otjGtwJEfVeizPU=";
   };
 
   build-system = [ poetry-core ];
