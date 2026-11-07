From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyasn1: 0.6.4 -> 0.6.5
Date: Sat, 07 Nov 2026 01:59:02 +0000
Message-ID: <584237.patch.1d341012356d@nixpkgs.nixlore.dev>
In-Reply-To: <584237@nixpkgs.nixlore.dev>
References: <584237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584237/commits/1d341012356db23b3af6dfaaaa84496c4c759108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyasn1/pyasn1/compare/v0.6.4...v0.6.5

Changelog: https://github.com/pyasn1/pyasn1/blob/v0.6.5/CHANGES.rst
---
 pkgs/development/python-modules/pyasn1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyasn1/default.nix b/pkgs/development/python-modules/pyasn1/default.nix
index 5f7f86c6317e..8adc22d89fe3 100644
--- a/pkgs/development/python-modules/pyasn1/default.nix
+++ b/pkgs/development/python-modules/pyasn1/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyasn1";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyasn1";
     repo = "pyasn1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZtsHANVUGk+LF17dEjePDm8ofX61P4f2/BTHqlscNd0=";
+    hash = "sha256-8p1OmjqnGtMIsc2dXLRIJVEFSH2zseWR46HmmKtogFw=";
   };
 
   build-system = [ setuptools ];
