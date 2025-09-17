From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pypy3Packages.pybind11: remove unused inputs
Date: Wed, 17 Sep 2025 16:42:41 +0000
Message-ID: <443802.patch.9cad683ff7ef@nixpkgs.nixlore.dev>
In-Reply-To: <443802@nixpkgs.nixlore.dev>
References: <443802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443802/commits/9cad683ff7ef877b02d3938e7450f0e7db10afe3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index 7560f24c9da4..4b49b52abe82 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   cmake,
   ninja,
@@ -14,7 +13,6 @@
   catch2,
   numpy,
   pytest,
-  libxcrypt,
   makeSetupHook,
 }:
 let
