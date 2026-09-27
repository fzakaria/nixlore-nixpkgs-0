From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pymorphy2: remove isPy3k check
Date: Sun, 27 Sep 2026 03:21:47 +0000
Message-ID: <567326.patch.ae28d168a02d@nixpkgs.nixlore.dev>
In-Reply-To: <567326@nixpkgs.nixlore.dev>
References: <567326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567326/commits/ae28d168a02d4bf10f0c748c0c4521b6bb0fc79e
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymorphy2/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy2/default.nix b/pkgs/development/python-modules/pymorphy2/default.nix
index 89c015e3f9db..40e8a19c4fe3 100644
--- a/pkgs/development/python-modules/pymorphy2/default.nix
+++ b/pkgs/development/python-modules/pymorphy2/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  isPy3k,
   python,
   dawg-python,
   docopt,
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.9.1";
   format = "setuptools";
 
-  disabled = !isPy3k;
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-hsRHFX3uLrI0HvvkU44SgadUdWuhqjLad6iWFMWLVgw=";
