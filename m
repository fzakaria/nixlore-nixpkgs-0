From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.demetriek: 1.3.0 -> 1.4.1
Date: Thu, 01 Oct 2026 21:21:08 +0000
Message-ID: <569187.patch.8251949e5f9d@nixpkgs.nixlore.dev>
In-Reply-To: <569187@nixpkgs.nixlore.dev>
References: <569187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569187/commits/8251949e5f9d3e40edaa68f65e2e16a0d8a68319
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-demetriek/compare/v1.3.0...v1.4.1

Changelog: https://github.com/frenck/python-demetriek/releases/tag/v1.4.1
---
 pkgs/development/python-modules/demetriek/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/demetriek/default.nix b/pkgs/development/python-modules/demetriek/default.nix
index 9a7ca6c39ec7..655ab8144fbf 100644
--- a/pkgs/development/python-modules/demetriek/default.nix
+++ b/pkgs/development/python-modules/demetriek/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "demetriek";
-  version = "1.3.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-demetriek";
     tag = "v${version}";
-    hash = "sha256-6vzQaifvQ24LpSQFwPMvEvb1wuyv0iRpLCFHFO9V7sc=";
+    hash = "sha256-dd6BoaUUz84nf3g3v4E78t0mDC+ZhXKe0ld2gCNurZs=";
   };
 
   postPatch = ''
