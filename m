From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.pyomie: provide click
Date: Tue, 14 Jul 2026 15:39:39 +0000
Message-ID: <541843.patch.5452ef2f30c7@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/5452ef2f30c721533b48b8014fcfc6ab1672a880
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was part of typer until they vendored it as _click.
---
 pkgs/development/python-modules/pyomie/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyomie/default.nix b/pkgs/development/python-modules/pyomie/default.nix
index 5c4e69d73407..16c54bbf9915 100644
--- a/pkgs/development/python-modules/pyomie/default.nix
+++ b/pkgs/development/python-modules/pyomie/default.nix
@@ -3,6 +3,7 @@
   aiohttp,
   aioresponses,
   buildPythonPackage,
+  click,
   deepdiff,
   fetchFromGitHub,
   poetry-core,
@@ -34,6 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiohttp
+    click
     rich
     typer
   ];
