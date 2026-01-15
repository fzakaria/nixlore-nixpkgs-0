From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.sphinx-rtd-theme: remove unused depencency
Date: Thu, 15 Jan 2026 13:34:21 +0000
Message-ID: <480374.patch.bb6f5d8d1247@nixpkgs.nixlore.dev>
In-Reply-To: <480374@nixpkgs.nixlore.dev>
References: <480374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480374/commits/bb6f5d8d1247f78d1c073c32bcd23b042c179996
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-rtd-theme/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
index 791f0b691d98..de9daa4f2025 100644
--- a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   docutils,
   sphinx,
-  readthedocs-sphinx-ext,
   sphinxcontrib-jquery,
   pytestCheckHook,
 }:
@@ -33,7 +32,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    readthedocs-sphinx-ext
   ];
 
   disabledTests = [
