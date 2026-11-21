From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.pydantic-xml: 2.21.1 -> 2.22.0
Date: Sat, 21 Nov 2026 22:08:13 +0000
Message-ID: <591501.patch.c1c5bc77c1f1@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/c1c5bc77c1f166ebc2c0947ce220f3129c9e9510
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dapper91/pydantic-xml/blob/refs/tags/v2.22.0/CHANGELOG.rst
---
 pkgs/development/python-modules/pydantic-xml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-xml/default.nix b/pkgs/development/python-modules/pydantic-xml/default.nix
index dd782188cadf..145caacf51f3 100644
--- a/pkgs/development/python-modules/pydantic-xml/default.nix
+++ b/pkgs/development/python-modules/pydantic-xml/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydantic-xml";
-  version = "2.21.1";
+  version = "2.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dapper91";
     repo = "pydantic-xml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yH42bXLw1CLgIrBnSkd8JQoafev71TnQlLf8Woa2cUY=";
+    hash = "sha256-IrsuVeCOpuOTPonxgjdsclYDXpOOUhNHNSXQsjrIOKM=";
   };
 
   build-system = [ poetry-core ];
