From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pydantic-graph: 2.14.1 -> 2.21.0
Date: Fri, 31 Jul 2026 15:19:43 +0000
Message-ID: <547795.patch.4402b2bf8b6c@nixpkgs.nixlore.dev>
In-Reply-To: <547795@nixpkgs.nixlore.dev>
References: <547795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547795/commits/4402b2bf8b6c399150836eea25800ce267806e9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic-ai/compare/v2.14.1...v2.21.0

Changelog: https://github.com/pydantic/pydantic-ai/releases/tag/v2.21.0
---
 pkgs/development/python-modules/pydantic-graph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-graph/default.nix b/pkgs/development/python-modules/pydantic-graph/default.nix
index 2f3f123757bc..36e48675ec9f 100644
--- a/pkgs/development/python-modules/pydantic-graph/default.nix
+++ b/pkgs/development/python-modules/pydantic-graph/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydantic-graph";
-  version = "2.14.1";
+  version = "2.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-ai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pqgNRwe3PeBUtMX9evYze6oKUeQJwEO5x9/XS8f9ago=";
+    hash = "sha256-hcCGy0Ke9kYit4vMyIWCz6q+EbIOFQmk0CQIBXWNcGU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/pydantic_graph";
