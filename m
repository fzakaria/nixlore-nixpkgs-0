From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.probatio: 0.11.4 -> 0.13.0
Date: Wed, 07 Oct 2026 16:29:59 +0000
Message-ID: <571402.patch.6c4b7601589b@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/6c4b7601589bc06a278825060d583aa5273745b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/frenck/probatio/releases/tag/v0.13.0
---
 pkgs/development/python-modules/probatio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/probatio/default.nix b/pkgs/development/python-modules/probatio/default.nix
index 24cbfc0e1a6b..5ffbccb77c00 100644
--- a/pkgs/development/python-modules/probatio/default.nix
+++ b/pkgs/development/python-modules/probatio/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "probatio";
-  version = "0.11.4";
+  version = "0.13.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "frenck";
     repo = "probatio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rYYYSoPsVtB3IFtetz/04YDhk7R2oHwm7NTgugK/1fc=";
+    hash = "sha256-FgPFlOrLjLNypg+uj7PXrIjQkSeqxWyXhy2EqpBnNOo=";
   };
 
   build-system = [ hatchling ];
