From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.energyzero: 2.1.1 -> 3.0.0
Date: Thu, 11 Sep 2025 17:25:14 +0000
Message-ID: <442107.patch.3faa0fb8b49a@nixpkgs.nixlore.dev>
In-Reply-To: <442107@nixpkgs.nixlore.dev>
References: <442107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442107/commits/3faa0fb8b49aeaeaa662c8aeb93d5e7c73f07324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klaasnicolaas/python-energyzero/compare/v2.1.1...v3.0.0

Changelog: https://github.com/klaasnicolaas/python-energyzero/releases/tag/v3.0.0
---
 pkgs/development/python-modules/energyzero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/energyzero/default.nix b/pkgs/development/python-modules/energyzero/default.nix
index a3896ec4c5c9..b6d03c41b9ec 100644
--- a/pkgs/development/python-modules/energyzero/default.nix
+++ b/pkgs/development/python-modules/energyzero/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "energyzero";
-  version = "2.1.1";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "klaasnicolaas";
     repo = "python-energyzero";
     tag = "v${version}";
-    hash = "sha256-KOeYdTruD8AN/NkLEKKJDUB/JkOoQwfAMZkp/RvvUQE=";
+    hash = "sha256-ka8bQYJp2C3Yu0p+kIxDG5ZIfJERxrM8ZWz3nSJJofM=";
   };
 
   postPatch = ''
