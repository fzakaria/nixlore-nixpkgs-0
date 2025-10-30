From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-pooldose: 0.7.0 -> 0.7.8
Date: Thu, 30 Oct 2025 01:58:35 +0000
Message-ID: <456872.patch.196e1e83a7b1@nixpkgs.nixlore.dev>
In-Reply-To: <456872@nixpkgs.nixlore.dev>
References: <456872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456872/commits/196e1e83a7b13cefd23612219f552ac54611afc7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmaertin/python-pooldose/compare/0.7.0...0.7.8

Changelog: https://github.com/lmaertin/python-pooldose/blob/0.7.8/CHANGELOG.md
---
 pkgs/development/python-modules/python-pooldose/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-pooldose/default.nix b/pkgs/development/python-modules/python-pooldose/default.nix
index 1f3c9b7a2a3b..a91945b27487 100644
--- a/pkgs/development/python-modules/python-pooldose/default.nix
+++ b/pkgs/development/python-modules/python-pooldose/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-pooldose";
-  version = "0.7.0";
+  version = "0.7.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmaertin";
     repo = "python-pooldose";
     tag = version;
-    hash = "sha256-tTJNmcBSSmrJgMnKeV5YTrvZWHFnmVKysJrEBXYTpAo=";
+    hash = "sha256-TOwogNRWmdbzEjvjSUYw9+5CXHfF2OXq8Jxaj3KsQ+A=";
   };
 
   build-system = [ setuptools ];
