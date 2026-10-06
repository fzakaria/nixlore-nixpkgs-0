From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.freenub: 0.1.0 -> 0.1.2
Date: Tue, 06 Oct 2026 21:52:55 +0000
Message-ID: <571077.patch.c607a22a55e3@nixpkgs.nixlore.dev>
In-Reply-To: <571077@nixpkgs.nixlore.dev>
References: <571077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571077/commits/c607a22a55e333c49b839c4920f0e691181e3c10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/freenub/compare/v0.1.0...v0.1.2

Changelog: https://github.com/bdraco/freenub/blob/0.1.2/CHANGELOG.md
---
 pkgs/development/python-modules/freenub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/freenub/default.nix b/pkgs/development/python-modules/freenub/default.nix
index ee075de2559b..419a4e9a8a6b 100644
--- a/pkgs/development/python-modules/freenub/default.nix
+++ b/pkgs/development/python-modules/freenub/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "freenub";
-  version = "0.1.0";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "freenub";
     tag = "v${version}";
-    hash = "sha256-UkW/7KUQ4uCu3cxDSL+kw0gjKjs4KnmxRIOLVP4hwyA=";
+    hash = "sha256-2yUuopr7sT2FvsiXlHnc7AnXcCAAEAyD0Rpc4j/nGmQ=";
   };
 
   build-system = [ poetry-core ];
