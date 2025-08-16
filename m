From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python313Packages.emojis: update ordering
Date: Sat, 16 Aug 2025 11:10:11 +0000
Message-ID: <434200.patch.5e2907d37cf0@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/5e2907d37cf04c4d61ab7ba6133dcd229471908d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emojis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
index 6044c6e2979b..996cc019f1a3 100644
--- a/pkgs/development/python-modules/emojis/default.nix
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -1,10 +1,10 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  lib,
+  pkgs,
   setuptools,
   unittestCheckHook,
-  pkgs,
-  lib,
 }:
 
 buildPythonPackage rec {
