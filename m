From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twscrape: fix build
Date: Sun, 05 Oct 2025 15:56:19 +0000
Message-ID: <448895.patch.58471c61c0db@nixpkgs.nixlore.dev>
In-Reply-To: <448895@nixpkgs.nixlore.dev>
References: <448895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448895/commits/58471c61c0db6f39ce5afc913018738c29041288
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twscrape/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/twscrape/default.nix b/pkgs/development/python-modules/twscrape/default.nix
index 4ee385b8b8c9..cdfb89d049da 100644
--- a/pkgs/development/python-modules/twscrape/default.nix
+++ b/pkgs/development/python-modules/twscrape/default.nix
@@ -10,6 +10,7 @@
   loguru,
   pyotp,
   pytestCheckHook,
+  pytest-asyncio,
   pytest-httpx,
   pythonOlder,
 }:
@@ -43,6 +44,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
     pytest-httpx
   ];
 
