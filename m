From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pydantic-graph: 2.54.0 -> 2.79.0
Date: Sat, 05 Dec 2026 01:29:13 +0000
Message-ID: <597751.patch.0e29b071ac47@nixpkgs.nixlore.dev>
In-Reply-To: <597751@nixpkgs.nixlore.dev>
References: <597751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597751/commits/0e29b071ac4741497a6355e4bc53ae587d47ee0e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic-ai/releases/tag/v2.79.0
---
 pkgs/development/python-modules/pydantic-graph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-graph/default.nix b/pkgs/development/python-modules/pydantic-graph/default.nix
index cab7f0474f81..97ec064f1822 100644
--- a/pkgs/development/python-modules/pydantic-graph/default.nix
+++ b/pkgs/development/python-modules/pydantic-graph/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydantic-graph";
-  version = "2.54.0";
+  version = "2.79.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-ai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fkE2rww4xoJgeGCF/MP4ijZySTcU411NriIVa7w6NXs=";
+    hash = "sha256-9jT5u578KtoSGH86VR41V4AYjPrcFUDmeBsTs+5H8qA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/pydantic_graph";
