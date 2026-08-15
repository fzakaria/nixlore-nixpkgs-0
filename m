From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-technove: 2.1.1 -> 2.1.2
Date: Sat, 15 Aug 2026 10:31:33 +0000
Message-ID: <552939.patch.b15059ab6344@nixpkgs.nixlore.dev>
In-Reply-To: <552939@nixpkgs.nixlore.dev>
References: <552939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552939/commits/b15059ab63449482d8e4434c0ec7301e774a4f34
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Moustachauve/pytechnove/releases/tag/v2.1.2
---
 .../python-modules/python-technove/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-technove/default.nix b/pkgs/development/python-modules/python-technove/default.nix
index d6da0d80d0e3..13f005ebb611 100644
--- a/pkgs/development/python-modules/python-technove/default.nix
+++ b/pkgs/development/python-modules/python-technove/default.nix
@@ -3,7 +3,6 @@
   aiohttp,
   aresponses,
   awesomeversion,
-  backoff,
   buildPythonPackage,
   cachetools,
   fetchFromGitHub,
@@ -12,19 +11,20 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  python-backoff,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "python-technove";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Moustachauve";
     repo = "pytechnove";
     tag = "v${version}";
-    hash = "sha256-TAB70EVrjxpl+vm3ncg45l2duaIXHjn7YKOURkS6k0k=";
+    hash = "sha256-Hbwrfib+ugjpYnVCuZZfbr+9eBeLN4q7WE5G2xGD0nk=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     awesomeversion
-    backoff
+    python-backoff
     cachetools
     yarl
   ];
