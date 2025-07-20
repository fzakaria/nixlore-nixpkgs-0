From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python3Packages.py-evm: 0.10.1-beta.2 -> 0.12.1-beta.1
Date: Sun, 20 Jul 2025 09:38:51 +0000
Message-ID: <426863.patch.9a378e929ca3@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/9a378e929ca3d8e4392b3a944134989a4f21af1c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-evm/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
index 9ec30e60434e..9b78ea9c6180 100644
--- a/pkgs/development/python-modules/py-evm/default.nix
+++ b/pkgs/development/python-modules/py-evm/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "py-evm";
-  version = "0.10.1-beta.2";
+  version = "0.12.1-beta.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "py-evm";
     tag = "v${version}";
-    hash = "sha256-2BWMen/6ZcL1/SgGP0XcrTC63+LEjZO7Ogb3anhavsE=";
+    hash = "sha256-n2F0ApdmIED0wrGuNN45lyb7cGu8pRn8mLDehT7Ru9E=";
   };
 
   build-system = [ setuptools ];
@@ -45,6 +45,7 @@ buildPythonPackage rec {
     eth-typing
     eth-utils
     lru-dict
+    pydantic
     py-ecc
     rlp
     trie
