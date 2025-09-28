From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.starlette: 0.47.2 -> 0.48.0
Date: Sun, 28 Sep 2025 00:36:04 +0000
Message-ID: <446799.patch.202dba105086@nixpkgs.nixlore.dev>
In-Reply-To: <446799@nixpkgs.nixlore.dev>
References: <446799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446799/commits/202dba105086f2d650771abf6ad7e0e3ece5f63b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/encode/starlette/compare/0.47.2...0.48.0

Changelog: https://www.starlette.io/release-notes/#0480
---
 pkgs/development/python-modules/starlette/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index c327f0bf46db..3d01862dbea4 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "starlette";
-  version = "0.47.2";
+  version = "0.48.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     owner = "encode";
     repo = "starlette";
     tag = version;
-    hash = "sha256-FseSZrLWuNaLro2iLMcfiCrbx2Gz8+aEmLaSk/+PgN4=";
+    hash = "sha256-FgMDOL/j9tcM+JN4kf73cIK6iM4+y/0D3r0hHIpp4jU=";
   };
 
   build-system = [ hatchling ];
