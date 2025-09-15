From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.xstatic-bootstrap: 4.5.3.1 -> 5.3.8.0
Date: Mon, 15 Sep 2025 03:52:12 +0000
Message-ID: <443053.patch.f9e94fccc1b0@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/f9e94fccc1b02a67731998e56c9ef9ba174413d2
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 .../python-modules/xstatic-bootstrap/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xstatic-bootstrap/default.nix b/pkgs/development/python-modules/xstatic-bootstrap/default.nix
index a51fbaafffb8..1e1933d4412f 100644
--- a/pkgs/development/python-modules/xstatic-bootstrap/default.nix
+++ b/pkgs/development/python-modules/xstatic-bootstrap/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "xstatic-bootstrap";
-  version = "4.5.3.1";
+  version = "5.3.8.0";
   format = "setuptools";
 
   src = fetchPypi {
-    pname = "XStatic-Bootstrap";
+    pname = "xstatic_bootstrap";
     inherit version;
-    sha256 = "cf67d205437b32508a88b69a7e7c5bbe2ca5a8ae71097391a6a6f510ebfd2820";
+    hash = "sha256-BPXMlbvlQ40ehR0GxMoa1/hL02oJtN5aH1S1JOhQaFk=";
   };
 
   # no tests implemented
