From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.serialx: 1.11.0 -> 1.15.1
Date: Tue, 27 Oct 2026 23:59:54 +0000
Message-ID: <579856.patch.010a21f35ffb@nixpkgs.nixlore.dev>
In-Reply-To: <579856@nixpkgs.nixlore.dev>
References: <579856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579856/commits/010a21f35ffb97c873e896b248e87cde4251f74c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/puddly/serialx/compare/v1.11.0...v1.15.1

Changelog: https://github.com/puddly/serialx/releases/tag/v1.15.1
---
 pkgs/development/python-modules/serialx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/serialx/default.nix b/pkgs/development/python-modules/serialx/default.nix
index 75bb7170086f..42f90b5f6595 100644
--- a/pkgs/development/python-modules/serialx/default.nix
+++ b/pkgs/development/python-modules/serialx/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "serialx";
-  version = "1.11.0";
+  version = "1.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "puddly";
     repo = "serialx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rZLETaVqdQAb4Xbu/fJ44GvevzUZWUWNqnoqmV6amyM=";
+    hash = "sha256-USyOgiF13iJ4t0AW4bIuimmgLOExdAGDgUPozA1D3js=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
