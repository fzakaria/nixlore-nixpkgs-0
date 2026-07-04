From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.py-ccm15: 0.1.2 -> 1.1.2
Date: Sat, 04 Jul 2026 22:49:52 +0000
Message-ID: <538525.patch.55f2e0c89ff2@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/55f2e0c89ff2a2b262bb4a21590791a0cc3680fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocalvo/py-ccm15/releases/tag/v1.1.2
---
 pkgs/development/python-modules/py-ccm15/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-ccm15/default.nix b/pkgs/development/python-modules/py-ccm15/default.nix
index d6371c1e012b..ace59fce7e14 100644
--- a/pkgs/development/python-modules/py-ccm15/default.nix
+++ b/pkgs/development/python-modules/py-ccm15/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "py-ccm15";
-  version = "0.1.2";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     # Therefore it should not be marked unstable
     # upstream issue: https://github.com/ocalvo/py-ccm15/issues/10
     tag = "v${version}";
-    hash = "sha256-QfitJzCFk0gnlcCvvKzuI4fS1lVm79q4xaDZFKKt458=";
+    hash = "sha256-qEowsu7ebnD5eCR7SiWEqLwR3yqoqOnuw4wSQm4rmHQ=";
   };
 
   build-system = [ setuptools ];
