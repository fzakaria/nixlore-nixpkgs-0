From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.langchain-community: remove dataclasses-json; add mypy-extensions to tests
Date: Sat, 11 Jul 2026 19:38:46 +0000
Message-ID: <540836.patch.2c0ab12c619b@nixpkgs.nixlore.dev>
In-Reply-To: <540836@nixpkgs.nixlore.dev>
References: <540836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540836/commits/2c0ab12c619bc68cac88e3e61d620b3f0f93510a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-community/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 8bf1c6cc0e4f..759c8cc35a29 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -9,7 +9,6 @@
 
   # dependencies
   aiohttp,
-  dataclasses-json,
   httpx-sse,
   langchain-classic,
   langchain-core,
@@ -25,6 +24,7 @@
   blockbuster,
   langchain-tests,
   lark,
+  mypy-extensions,
   pandas,
   pytest-asyncio,
   pytest-mock,
@@ -61,7 +61,6 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
-    dataclasses-json
     httpx-sse
     langchain-classic
     langchain-core
@@ -80,6 +79,7 @@ buildPythonPackage rec {
     blockbuster
     langchain-tests
     lark
+    mypy-extensions
     pandas
     pytest-asyncio
     pytest-mock
