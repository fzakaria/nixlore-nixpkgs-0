From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.aioguardian: 2025.02.0 -> 2026.01.0
Date: Mon, 26 Jan 2026 11:40:26 +0000
Message-ID: <483955.patch.a7c85be7adbb@nixpkgs.nixlore.dev>
In-Reply-To: <483955@nixpkgs.nixlore.dev>
References: <483955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483955/commits/a7c85be7adbb9153933ec3ead43331aff0afa510
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bachya/aioguardian/compare/2025.02.0...2026.01.0

Changelog: https://github.com/bachya/aioguardian/releases/tag/2026.01.0
---
 pkgs/development/python-modules/aioguardian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioguardian/default.nix b/pkgs/development/python-modules/aioguardian/default.nix
index a26fdf313b66..41a5c502da59 100644
--- a/pkgs/development/python-modules/aioguardian/default.nix
+++ b/pkgs/development/python-modules/aioguardian/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aioguardian";
-  version = "2025.02.0";
+  version = "2026.01.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "bachya";
     repo = "aioguardian";
     tag = version;
-    hash = "sha256-RoVD2O/OAk4l96kYEq7ZM/2QuckcPxDluf1MT4HdKc4=";
+    hash = "sha256-p0rSN00CxTJsoo5iD3jsnTPUIl3G/fDc6tMjj0H0MuE=";
   };
 
   postPatch = ''
