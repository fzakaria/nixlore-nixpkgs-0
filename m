From: "Melody Kelly" <melody@melody.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncstdlib: 3.13.3 -> 3.14.0
Date: Sat, 21 Mar 2026 03:32:21 +0000
Message-ID: <501837.patch.526dd7996acb@nixpkgs.nixlore.dev>
In-Reply-To: <501837@nixpkgs.nixlore.dev>
References: <501837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501837/commits/526dd7996acb386c22cae08e045aa03fec63ad04
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/maxfischer2781/asyncstdlib/releases/tag/v3.14.0

Closes #501616
---
 pkgs/development/python-modules/asyncstdlib/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/asyncstdlib/default.nix b/pkgs/development/python-modules/asyncstdlib/default.nix
index c295a4e1592c..80229f92cf5f 100644
--- a/pkgs/development/python-modules/asyncstdlib/default.nix
+++ b/pkgs/development/python-modules/asyncstdlib/default.nix
@@ -4,23 +4,19 @@
   fetchFromGitHub,
   flit-core,
   pytestCheckHook,
-  pythonAtLeast,
   typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncstdlib";
-  version = "3.13.3";
+  version = "3.14.0";
   pyproject = true;
 
-  # https://github.com/maxfischer2781/asyncstdlib/issues/189
-  disabled = pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "maxfischer2781";
     repo = "asyncstdlib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3mM97zB/pEw8/kPO6jUL7dz6Q7kVatfsURy+5zSq9Bs=";
+    hash = "sha256-zp6F+Otb1d8kqdLO99shBA7ny7Zjq027T2dtTGHTcqI=";
   };
 
   build-system = [ flit-core ];
