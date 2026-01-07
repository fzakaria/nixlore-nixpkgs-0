From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/57] python3Packages.python-pooldose: 0.8.0 -> 0.8.1
Date: Wed, 07 Jan 2026 18:10:21 +0000
Message-ID: <477824.patch.9fe3cde8c5cd@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/9fe3cde8c5cde8ff2bf14f50c912d7b70f2d6ee2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmaertin/python-pooldose/compare/0.8.0...0.8.1

Changelog: https://github.com/lmaertin/python-pooldose/blob/0.8.1/CHANGELOG.md
---
 .../python-modules/python-pooldose/default.nix            | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-pooldose/default.nix b/pkgs/development/python-modules/python-pooldose/default.nix
index e0cc2e089ea3..14fadd6d424b 100644
--- a/pkgs/development/python-modules/python-pooldose/default.nix
+++ b/pkgs/development/python-modules/python-pooldose/default.nix
@@ -12,20 +12,16 @@
 
 buildPythonPackage rec {
   pname = "python-pooldose";
-  version = "0.8.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmaertin";
     repo = "python-pooldose";
     tag = version;
-    hash = "sha256-zOl+c/bJmCH3ZUKcZDbRhnfctiQoq6z+C6LGHN6Jrhc=";
+    hash = "sha256-NhUl9wFUuMhkarswVSM4I98rkCFV/iPYoq49Hl59i00=";
   };
 
-  postPatch = ''
-    rm -r src/pooldose/values/__pycache__
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
