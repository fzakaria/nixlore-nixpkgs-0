From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.lxmf: 1.3.0 -> 1.3.1
Date: Fri, 20 Nov 2026 20:46:50 +0000
Message-ID: <590991.patch.83bf9b78b176@nixpkgs.nixlore.dev>
In-Reply-To: <590991@nixpkgs.nixlore.dev>
References: <590991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590991/commits/83bf9b78b176a497a9be7607a91a3185fcd4e0bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/markqvist/LXMF/releases/tag/1.3.1
---
 pkgs/development/python-modules/lxmf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index 27fa254cdf1d..ef3f2226900f 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxmf";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "lxmf";
-    hash = "sha256-WEdTSn5pdoQl4C/xWQlrrzhayZwJGdp56e0BAOj0aBQ=";
+    hash = "sha256-905ygZepWZofaUywV7gvbIlr8g3thhPusbFn3wK7GZ8=";
   };
 
   build-system = [ setuptools ];
