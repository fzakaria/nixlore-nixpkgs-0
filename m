From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ax-platform: 1.2.0 -> 1.2.1
Date: Wed, 26 Nov 2025 13:12:22 +0000
Message-ID: <465254.patch.d3e92484df56@nixpkgs.nixlore.dev>
In-Reply-To: <465254@nixpkgs.nixlore.dev>
References: <465254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465254/commits/d3e92484df56053ba7bae05cb612da1e2bcc474a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/ax/compare/refs/tags/1.2.0...refs/tags/1.2.1

Changelog: https://github.com/facebook/Ax/releases/tag/1.2.1
---
 pkgs/development/python-modules/ax-platform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 8808854e3550..6fea52b2f2d0 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "ax-platform";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "ax";
     tag = version;
-    hash = "sha256-HZRo7jo5f3nnAha3evLTmI3caLhz7kIbP9CA6zaH4Zg=";
+    hash = "sha256-WjJhBSj5lKt1ygrJ2QdxUxEvCrfnanLY8yWs7qy/GIY=";
   };
 
   env.ALLOW_BOTORCH_LATEST = "1";
