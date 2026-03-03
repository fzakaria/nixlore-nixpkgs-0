From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysrdaligateway: 0.20.2 -> 0.20.3
Date: Tue, 03 Mar 2026 05:12:11 +0000
Message-ID: <496095.patch.59ad093d4ddf@nixpkgs.nixlore.dev>
In-Reply-To: <496095@nixpkgs.nixlore.dev>
References: <496095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496095/commits/59ad093d4ddfbcce563ff41a5f4c906a7970307c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maginawin/PySrDaliGateway/compare/v0.20.2...v0.20.3

Changelog: https://github.com/maginawin/PySrDaliGateway/releases/tag/v0.20.3
---
 pkgs/development/python-modules/pysrdaligateway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysrdaligateway/default.nix b/pkgs/development/python-modules/pysrdaligateway/default.nix
index c3f3a14a35e9..57b148571b87 100644
--- a/pkgs/development/python-modules/pysrdaligateway/default.nix
+++ b/pkgs/development/python-modules/pysrdaligateway/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pysrdaligateway";
-  version = "0.20.2";
+  version = "0.20.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maginawin";
     repo = "PySrDaliGateway";
     tag = "v${version}";
-    hash = "sha256-JZ4+HJ53p28iqr62E/SCW7/ohv4/skyvRaIea24+mzM=";
+    hash = "sha256-D98hT87xcLxwOKHgd0M4wIdQIrojxYhtEFlw3hkE2FI=";
   };
 
   build-system = [ setuptools ];
