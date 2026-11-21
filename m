From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.oauthlib: 4.0.0 -> 4.0.1
Date: Sat, 21 Nov 2026 22:08:56 +0000
Message-ID: <591501.patch.48c9392812c1@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/48c9392812c1ab3fb06e3ff8d3e0f20c9fa659f8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oauthlib/oauthlib/blob/v4.0.1/CHANGELOG.rst
---
 pkgs/development/python-modules/oauthlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
index fa12ba63ab7e..d647d0e3aa1a 100644
--- a/pkgs/development/python-modules/oauthlib/default.nix
+++ b/pkgs/development/python-modules/oauthlib/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "oauthlib";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oauthlib";
     repo = "oauthlib";
     tag = "v${version}";
-    hash = "sha256-E1XT1UEfcBA+C2e2t8MrM+RkmXjwSE62QVDKQjVA+3M=";
+    hash = "sha256-0Me+Szy6US7+TV3A22Yb8hhJzMQhv7ZSUEHhDVI0FHw=";
   };
 
   nativeBuildInputs = [ setuptools ];
