From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brotlicffi: 1.2.0.1 -> 1.2.1.0
Date: Sat, 24 Oct 2026 22:22:19 +0000
Message-ID: <578543.patch.1eed044fcddf@nixpkgs.nixlore.dev>
In-Reply-To: <578543@nixpkgs.nixlore.dev>
References: <578543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578543/commits/1eed044fcddf202600b313e3b63b035d076634c4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-hyper/brotlicffi/compare/v1.2.0.1...v1.2.1.0

Changelog: https://github.com/python-hyper/brotlicffi/blob/v1.2.1.0/HISTORY.rst
---
 pkgs/development/python-modules/brotlicffi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 03cf43842f9b..dac352486917 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "brotlicffi";
-  version = "1.2.0.1";
+  version = "1.2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-hyper";
     repo = "brotlicffi";
     tag = "v${version}";
-    hash = "sha256-NRPjTtAlsDohdn5PQ6TOYCrm2xlU9mpfMIplNv4zVMk=";
+    hash = "sha256-N2zxPLsCaXcLpthGvbaKerWayo3ZGMOQ0Is5cpgXGKA=";
   };
 
   build-system = [ setuptools ];
