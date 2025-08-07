From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-scrypt: 0.8.27 -> 0.9.4
Date: Thu, 07 Aug 2025 10:10:43 +0000
Message-ID: <431711.patch.1782678a7e31@nixpkgs.nixlore.dev>
In-Reply-To: <431711@nixpkgs.nixlore.dev>
References: <431711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431711/commits/1782678a7e31ed003bb3fca9fd17ba7831f4670d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-scrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-scrypt/default.nix b/pkgs/development/python-modules/py-scrypt/default.nix
index bf2bf239145a..40b63ed85d6c 100644
--- a/pkgs/development/python-modules/py-scrypt/default.nix
+++ b/pkgs/development/python-modules/py-scrypt/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "py-scrypt";
-  version = "0.8.27";
+  version = "0.9.4";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "scrypt";
     inherit version;
-    hash = "sha256-p7Y3hI7VGMHqKzGp7Kqj9JYWWY2EQt6HBs8fAfur8Kc=";
+    hash = "sha256-DSEgELqMLlVHW6YljzDO5NoEMgF1FNj26FW38fjFXHc=";
   };
 
   buildInputs = [ openssl ];
