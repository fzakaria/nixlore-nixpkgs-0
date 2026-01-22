From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyatv: 0.16.1 -> 0.17.0
Date: Thu, 22 Jan 2026 00:40:56 +0000
Message-ID: <482488.patch.91c3d611e46c@nixpkgs.nixlore.dev>
In-Reply-To: <482488@nixpkgs.nixlore.dev>
References: <482488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482488/commits/91c3d611e46c1abe68ab30c6f4dfdd819edaaa27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/postlund/pyatv/blob/v0.17.0/CHANGES.md
---
 pkgs/development/python-modules/pyatv/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
index 83b1e0fdd08a..579c10440ba0 100644
--- a/pkgs/development/python-modules/pyatv/default.nix
+++ b/pkgs/development/python-modules/pyatv/default.nix
@@ -29,21 +29,16 @@
 
 buildPythonPackage rec {
   pname = "pyatv";
-  version = "0.16.1";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "postlund";
     repo = "pyatv";
     tag = "v${version}";
-    hash = "sha256-b5u9u5CD/1W422rCxHvoyBqT5CuBAh68/EUBzNDcXoE=";
+    hash = "sha256-wsLqG1yJf5A3BMgpbQMrXn6NzpcF4BU1TD+0NJ6Nt7c=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "pytest-runner" ""
-  '';
-
   pythonRelaxDeps = [
     "aiohttp"
     "async_timeout"
