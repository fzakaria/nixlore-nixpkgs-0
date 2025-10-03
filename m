From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.reolink-aio: 0.16.0 -> 0.16.1
Date: Fri, 03 Oct 2025 06:22:15 +0000
Message-ID: <448152.patch.c2a82a744609@nixpkgs.nixlore.dev>
In-Reply-To: <448152@nixpkgs.nixlore.dev>
References: <448152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448152/commits/c2a82a7446098ec91e0276e708a15147ea765c6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starkillerOG/reolink_aio/compare/0.16.0...0.16.1

Changelog: https://github.com/starkillerOG/reolink_aio/releases/tag/0.16.1
---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 25875dcb3ae9..10603b5b59bb 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "reolink-aio";
-  version = "0.16.0";
+  version = "0.16.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = version;
-    hash = "sha256-pxU3QuBH/xV77YLp0JqfYTJPVIbLvRKuaWnH5YU6vsE=";
+    hash = "sha256-CLn/aojExLQa3yMqbzLWYAAc4pLKHZ8Nrm4vbjn/ZTM=";
   };
 
   build-system = [ setuptools ];
