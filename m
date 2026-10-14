From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filelock: 3.32.4 -> 4.1.2
Date: Wed, 14 Oct 2026 20:02:03 +0000
Message-ID: <574125.patch.f52cd0fba00f@nixpkgs.nixlore.dev>
In-Reply-To: <574125@nixpkgs.nixlore.dev>
References: <574125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574125/commits/f52cd0fba00f866cfe97dbb701c3e2d73bec9efb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/filelock/compare/3.32.4...4.1.2

Changelog: https://github.com/tox-dev/filelock/blob/4.1.2/docs/changelog.rst
---
 pkgs/development/python-modules/filelock/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index dea52117c354..21b91a3beb4e 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "filelock";
-  version = "3.32.4";
+  version = "4.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "filelock";
     tag = finalAttrs.version;
-    hash = "sha256-pYtfPduGEkE1cbyDn72SqAnLIg63+BwARpI10agdTIc=";
+    hash = "sha256-0JHYz1HSr8oZcJ6/70mmO74vvlG0LvmalG8MZ9rGn7M=";
   };
 
   build-system = [
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/tox-dev/filelock/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/tox-dev/filelock/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     description = "Platform independent file lock for Python";
     homepage = "https://github.com/benediktschmitt/py-filelock";
     license = lib.licenses.mit;
