From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/99] python313Packages.kasa-crypt: remove disabled
Date: Wed, 08 Oct 2025 09:59:02 +0000
Message-ID: <449842.patch.03a2322770e9@nixpkgs.nixlore.dev>
In-Reply-To: <449842@nixpkgs.nixlore.dev>
References: <449842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449842/commits/03a2322770e9efc5e568fd6f466fc4fced065b60
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the restriction on Python version older than 3.7.
---
 pkgs/development/python-modules/kasa-crypt/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/kasa-crypt/default.nix b/pkgs/development/python-modules/kasa-crypt/default.nix
index ecc9aea35eb3..e48ed869bc95 100644
--- a/pkgs/development/python-modules/kasa-crypt/default.nix
+++ b/pkgs/development/python-modules/kasa-crypt/default.nix
@@ -7,7 +7,6 @@
   pytestCheckHook,
   pytest-cov-stub,
   setuptools,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "kasa-crypt";
