From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.m2crypto: remove disabled
Date: Tue, 07 Oct 2025 05:49:34 +0000
Message-ID: <449367.patch.7c4472314cb9@nixpkgs.nixlore.dev>
In-Reply-To: <449367@nixpkgs.nixlore.dev>
References: <449367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449367/commits/7c4472314cb97b19a8e68f682853eb919fcd2db4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the restriction on Python version for m2crypto.
---
 pkgs/development/python-modules/m2crypto/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index d150fd8fd7be..d3e8ba6e4312 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -6,7 +6,6 @@
   fetchurl,
   openssl,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   swig,
 }:
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "0.46.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-E8L6iVYve4r0DMdLVfSQvl4quMz7c58RwW085iIaYbo=";
