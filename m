From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.asyncclick: 8.3.0.5 -> 8.4.2.1
Date: Sat, 24 Oct 2026 17:19:40 +0000
Message-ID: <578393.patch.b3dc0e3de358@nixpkgs.nixlore.dev>
In-Reply-To: <578393@nixpkgs.nixlore.dev>
References: <578393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578393/commits/b3dc0e3de358118db0833b44c5e53e372c3a298a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-trio/asyncclick/compare/8.3.0.5+async...8.4.2.1+async

Changelog: https://github.com/python-trio/asyncclick/blob/8.4.2.1+async/CHANGES.rst
---
 pkgs/development/python-modules/asyncclick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncclick/default.nix b/pkgs/development/python-modules/asyncclick/default.nix
index 81a172bcfaf1..4ac8ad337fd3 100644
--- a/pkgs/development/python-modules/asyncclick/default.nix
+++ b/pkgs/development/python-modules/asyncclick/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "asyncclick";
-  version = "8.3.0.5";
+  version = "8.4.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-trio";
     repo = "asyncclick";
     tag = "${version}+async";
-    hash = "sha256-gKtxwI/vDB2pDrhiA+e1TClwW5nXvBRCMF3oCNoLaDo=";
+    hash = "sha256-KTWNftj/nYoknBPyFfz//S2AwJNp1RCUT2QsTU3DISg=";
   };
 
   build-system = [ flit-core ];
