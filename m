From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocstrings-python: 2.0.2 -> 2.0.3
Date: Mon, 04 May 2026 07:21:49 +0000
Message-ID: <516361.patch.1dcf7e30d385@nixpkgs.nixlore.dev>
In-Reply-To: <516361@nixpkgs.nixlore.dev>
References: <516361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516361/commits/1dcf7e30d3856861b2b17adefce71f2e70735d8a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mkdocstrings/python/compare/2.0.2...2.0.3

Changelog: https://github.com/mkdocstrings/python/blob/2.0.3/CHANGELOG.md
---
 .../python-modules/mkdocstrings-python/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocstrings-python/default.nix b/pkgs/development/python-modules/mkdocstrings-python/default.nix
index 699a55cd09dd..e6da370bee3f 100644
--- a/pkgs/development/python-modules/mkdocstrings-python/default.nix
+++ b/pkgs/development/python-modules/mkdocstrings-python/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocstrings-python";
-  version = "2.0.2";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "python";
     tag = finalAttrs.version;
-    hash = "sha256-MCR304sOqlS4azZOoNa4klITDdr+bD8N6wEZBuHhZms=";
+    hash = "sha256-4PjAgz3DRZ6Ortu/96/Gf1ytuCDceHRdFblRPGXLHlQ=";
   };
 
   build-system = [ pdm-backend ];
