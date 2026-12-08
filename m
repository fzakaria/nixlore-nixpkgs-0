From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] python3Packages.reolink-aio: 0.23.2 -> 0.23.3
Date: Tue, 08 Dec 2026 00:27:06 +0000
Message-ID: <599026.patch.32df287875ff@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/32df287875ff82a196e88fe28a08a3773a7e8276
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starkillerOG/reolink_aio/compare/0.23.2...0.23.3

Changelog: https://github.com/starkillerOG/reolink_aio/releases/tag/0.23.3
---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 62bbc4eb3712..0f06246ae317 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reolink-aio";
-  version = "0.23.2";
+  version = "0.23.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-ScOrlAkTa2yib4NDZd0vhnXdnBIZbvXKv3KY7T6WdOU=";
+    hash = "sha256-tZcGDApk4nHQZtJA0B+LcU4de9RW5+J9/mhbxYYawp8=";
   };
 
   build-system = [ setuptools ];
