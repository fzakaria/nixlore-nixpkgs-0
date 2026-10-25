From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tomlkit: 0.15.1 -> 0.15.2
Date: Sun, 25 Oct 2026 16:58:08 +0000
Message-ID: <578896.patch.9ed93405acb7@nixpkgs.nixlore.dev>
In-Reply-To: <578896@nixpkgs.nixlore.dev>
References: <578896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578896/commits/9ed93405acb79e8be1f23e8a00660153af01151f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-poetry/tomlkit/blob/0.15.2/CHANGELOG.md
---
 pkgs/development/python-modules/tomlkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index c2df343ec360..69833309102f 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tomlkit";
-  version = "0.15.1";
+  version = "0.15.2";
   pyproject = true;
 
   # github fetcher causes infinite recursion via gtk-doc
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-4lu/OIQwBSRiEKEpgndvJ/mcub5nFg4UQ00MDSHuHpc=";
+    hash = "sha256-g+MnVbodINk0C9Bp7pfp9iMrojRrY//LpCXeAffjJ6Y=";
   };
 
   build-system = [ poetry-core ];
