From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.elastic-transport: 8.17.1 -> 9.1.0
Date: Mon, 11 Aug 2025 21:59:12 +0000
Message-ID: <432941.patch.3f30c111534c@nixpkgs.nixlore.dev>
In-Reply-To: <432941@nixpkgs.nixlore.dev>
References: <432941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432941/commits/3f30c111534c35013f0d4c33d58f51918751a09e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elastic/elastic-transport-python/compare/refs/tags/v8.17.1...refs/tags/v9.1.0

Changelog: https://github.com/elastic/elastic-transport-python/releases/tag/v9.1.0
---
 pkgs/development/python-modules/elastic-transport/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
index fe29e2841651..33698d12bfe0 100644
--- a/pkgs/development/python-modules/elastic-transport/default.nix
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "elastic-transport";
-  version = "8.17.1";
+  version = "9.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "elastic";
     repo = "elastic-transport-python";
     tag = "v${version}";
-    hash = "sha256-LWSvE88wEwMxRi6IZsMkIRP8UTRfImC9QZnuka1oiso=";
+    hash = "sha256-jXZjVAMs9JBBu8BR5I4RqfSiXDnDUThFfsmn6LzqQjM=";
   };
 
   build-system = [ setuptools ];
