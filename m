From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.starlette-context: 0.4.0 -> 0.5.1
Date: Wed, 04 Mar 2026 20:33:44 +0000
Message-ID: <496689.patch.0bf27e47e1f9@nixpkgs.nixlore.dev>
In-Reply-To: <496689@nixpkgs.nixlore.dev>
References: <496689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496689/commits/0bf27e47e1f9cd7266cbe4d09a6f6e0fd8a45de1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tomwojcik/starlette-context/releases/tag/v0.5.1
---
 .../python-modules/starlette-context/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-context/default.nix b/pkgs/development/python-modules/starlette-context/default.nix
index 1aa054adc8a3..730c9185ff3b 100644
--- a/pkgs/development/python-modules/starlette-context/default.nix
+++ b/pkgs/development/python-modules/starlette-context/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   httpx,
-  poetry-core,
+  hatchling,
   pytest-asyncio,
   pytestCheckHook,
   starlette,
@@ -11,17 +11,17 @@
 
 buildPythonPackage rec {
   pname = "starlette-context";
-  version = "0.4.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomwojcik";
     repo = "starlette-context";
     tag = "v${version}";
-    hash = "sha256-PzVZ458TdBLdbFJDN+X8hVU5zsRxcesihoDB+jRaKAg=";
+    hash = "sha256-cxhTrLLIjlqaR07VVgHmvYctk7+7fDjbGb39PbJbGgk=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [ starlette ];
 
