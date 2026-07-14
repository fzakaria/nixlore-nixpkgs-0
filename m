From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.weasel: provide click
Date: Tue, 14 Jul 2026 15:38:58 +0000
Message-ID: <541843.patch.daa95195dd68@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/daa95195dd68c8f34a50ceb106b4bf3ad0c8fcd6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously provided through typer, but they vendored click as _click.
---
 pkgs/development/python-modules/weasel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index 196a3982cf64..af8cc175d8ee 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -7,6 +7,7 @@
   setuptools,
 
   # dependencies
+  click,
   cloudpathlib,
   confection,
   httpx,
@@ -38,6 +39,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   dependencies = [
+    click
     cloudpathlib
     confection
     httpx
