From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 6.21.2 -> 6.21.3
Date: Tue, 27 Oct 2026 17:08:01 +0000
Message-ID: <579718.patch.b3e67d5f78ec@nixpkgs.nixlore.dev>
In-Reply-To: <579718@nixpkgs.nixlore.dev>
References: <579718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579718/commits/b3e67d5f78ec825b2cd5618e69a6732a1f6f8787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.21.2...6.21.3

Changelog: https://github.com/py-pdf/pypdf/blob/6.21.3/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 0395c09927cd..1bc34f5d1b4c 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.21.2";
+  version = "6.21.3";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-fbalE7me0sLhwDnl8iM7w/ghVBKuyj8L/fp5TP99w4g=";
+    hash = "sha256-2wODdwGWT8i1wFWsrtnQP9EHQcN6Y0K6oenzC/xa6ac=";
   };
 
   outputs = [
