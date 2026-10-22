From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filelock: 4.1.2 -> 4.2.4
Date: Thu, 22 Oct 2026 01:46:09 +0000
Message-ID: <577152.patch.9798f6637a3a@nixpkgs.nixlore.dev>
In-Reply-To: <577152@nixpkgs.nixlore.dev>
References: <577152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577152/commits/9798f6637a3a5cf088f35ff5b721c1ae4505c2b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/filelock/compare/4.1.2...4.2.4

Changelog: https://github.com/tox-dev/filelock/blob/4.2.4/docs/changelog.rst
---
 pkgs/development/python-modules/filelock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 21b91a3beb4e..2023f48314e0 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "filelock";
-  version = "4.1.2";
+  version = "4.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "filelock";
     tag = finalAttrs.version;
-    hash = "sha256-0JHYz1HSr8oZcJ6/70mmO74vvlG0LvmalG8MZ9rGn7M=";
+    hash = "sha256-oN4nr4p/vPpg5620LEpqYILofYl2rpaPN5lJqySR6ZE=";
   };
 
   build-system = [
