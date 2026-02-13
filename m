From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.pytest-aio: 2.0.0 -> 2.1.7
Date: Fri, 13 Feb 2026 10:24:20 +0000
Message-ID: <490067.patch.fb227f1a9b51@nixpkgs.nixlore.dev>
In-Reply-To: <490067@nixpkgs.nixlore.dev>
References: <490067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490067/commits/fb227f1a9b51b9d7074ecd40ac5117edfe226ef4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klen/pytest-aio/compare/43681bcfc6d2ee07bf9397a1b42d1ccfbb891deb...43681bcfc6d2ee07bf9397a1b42d1ccfbb891deb

Changelog: https://github.com/klen/pytest-aio/blob/2.1.7/CHANGELOG.md
---
 .../python-modules/pytest-aio/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-aio/default.nix b/pkgs/development/python-modules/pytest-aio/default.nix
index 704d91641026..4c1cccfc0d6c 100644
--- a/pkgs/development/python-modules/pytest-aio/default.nix
+++ b/pkgs/development/python-modules/pytest-aio/default.nix
@@ -4,29 +4,29 @@
   buildPythonPackage,
   curio-compat,
   fetchFromGitHub,
+  hatchling,
   hypothesis,
   pytest,
   pytestCheckHook,
   pythonOlder,
-  poetry-core,
-  trio,
   trio-asyncio,
+  trio,
   uvloop,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-aio";
-  version = "2.0.0";
+  version = "2.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klen";
     repo = "pytest-aio";
-    rev = "43681bcfc6d2ee07bf9397a1b42d1ccfbb891deb";
-    hash = "sha256-IBtiy4pyXblIkYQunFO6HpBkCnBcEpTqcFtVELrULkk=";
+    tag = version;
+    hash = "sha256-HvD7bBT8QX9Au5TON4yLit2AOLVSRGqdkkwenyqzhpo=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   buildInputs = [ pytest ];
 
