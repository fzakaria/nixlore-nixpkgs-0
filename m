From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.oauthlib: 3.3.1 -> 4.0.0
Date: Tue, 17 Nov 2026 09:42:59 +0000
Message-ID: <589427.patch.5123434a433f@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/5123434a433f612622b1707b9816f4fb68f20c7c
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oauthlib/oauthlib/blob/v4.0.0/CHANGELOG.rst
---
 pkgs/development/python-modules/oauthlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
index 12b7a29daea5..fa12ba63ab7e 100644
--- a/pkgs/development/python-modules/oauthlib/default.nix
+++ b/pkgs/development/python-modules/oauthlib/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "oauthlib";
-  version = "3.3.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oauthlib";
     repo = "oauthlib";
     tag = "v${version}";
-    hash = "sha256-ZTmR+pTNQaRQMnUA+8hXM5VACRd8Hn62KTNooy5FQyk=";
+    hash = "sha256-E1XT1UEfcBA+C2e2t8MrM+RkmXjwSE62QVDKQjVA+3M=";
   };
 
   nativeBuildInputs = [ setuptools ];
