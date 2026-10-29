From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pep517: remove pip dependency
Date: Thu, 29 Oct 2026 13:34:57 +0000
Message-ID: <580509.patch.60295a5ee418@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509/commits/60295a5ee418a5dba18a368e4785c828c6c8afdf
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds well without
---
 pkgs/development/python-modules/pep517/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pep517/default.nix b/pkgs/development/python-modules/pep517/default.nix
index c289334dc2ca..d8c13f5604b5 100644
--- a/pkgs/development/python-modules/pep517/default.nix
+++ b/pkgs/development/python-modules/pep517/default.nix
@@ -8,7 +8,6 @@
   setuptools,
   testpath,
   mock,
-  pip,
 }:
 
 buildPythonPackage rec {
@@ -32,7 +31,6 @@ buildPythonPackage rec {
     setuptools
     testpath
     mock
-    pip
   ];
 
   disabledTests = [
