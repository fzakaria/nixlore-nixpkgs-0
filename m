From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydrawise: 2026.9.1 -> 2026.10.1
Date: Sat, 24 Oct 2026 19:27:35 +0000
Message-ID: <578455.patch.7bd85feca2ef@nixpkgs.nixlore.dev>
In-Reply-To: <578455@nixpkgs.nixlore.dev>
References: <578455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578455/commits/7bd85feca2ef7e919a8c090ad926e0c54ed1ad9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dknowles2/pydrawise/releases/tag/2026.10.1
---
 pkgs/development/python-modules/pydrawise/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydrawise/default.nix b/pkgs/development/python-modules/pydrawise/default.nix
index 0fcb575ef3d4..d1bb657b90b1 100644
--- a/pkgs/development/python-modules/pydrawise/default.nix
+++ b/pkgs/development/python-modules/pydrawise/default.nix
@@ -8,23 +8,24 @@
   freezegun,
   gql,
   graphql-core,
+  pydantic,
   pytest-asyncio,
   pytestCheckHook,
   requests,
-  setuptools,
   setuptools-scm,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pydrawise";
-  version = "2026.9.1";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dknowles2";
     repo = "pydrawise";
     tag = finalAttrs.version;
-    hash = "sha256-KlQ1SGqCx2PD+x0OfHYCgOemRZJovsXHg6UbAIf1QSs=";
+    hash = "sha256-1Ips30vk+utFL2IOaXZ3ApbaCxscY41h2pBOenB5AWM=";
   };
 
   build-system = [
@@ -37,6 +38,7 @@ buildPythonPackage (finalAttrs: {
     apischema
     gql
     graphql-core
+    pydantic
     requests
   ];
 
