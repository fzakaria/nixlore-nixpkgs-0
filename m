From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-asyncio: 1.4.1 -> 1.4.1.post1
Date: Mon, 09 Nov 2026 19:21:06 +0000
Message-ID: <585653.patch.b2b480496fdc@nixpkgs.nixlore.dev>
In-Reply-To: <585653@nixpkgs.nixlore.dev>
References: <585653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585653/commits/b2b480496fdc7465c7c74247fdd07672d6be84da
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-asyncio/compare/v1.4.1...v1.4.1.post1

Changelog: https://github.com/pytest-dev/pytest-asyncio/blob/v1.4.1.post1/docs/reference/changelog.rst
---
 pkgs/development/python-modules/pytest-asyncio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index 00696aaeb989..d925d757ffb8 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-asyncio";
-  version = "1.4.1";
+  version = "1.4.1.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-asyncio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gXBxFf+DcSTufQxSCZmLWdBKOM5ZtL9OEehp05hS5hc=";
+    hash = "sha256-4/fL+9JPhvOPB8Y5R/3vKOQhH48NiFhylg1c7NYBwcc=";
   };
 
   build-system = [ setuptools-scm ];
