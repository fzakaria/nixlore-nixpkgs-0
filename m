From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.phonopy: 4.4.0 -> 4.7.2
Date: Thu, 01 Oct 2026 21:49:42 +0000
Message-ID: <569197.patch.c63d4ca41efa@nixpkgs.nixlore.dev>
In-Reply-To: <569197@nixpkgs.nixlore.dev>
References: <569197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569197/commits/c63d4ca41efae07024b23eccb2d7739419f628b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/phonopy/phonopy/compare/v4.4.0...v4.7.2

Changelog: http://phonopy.github.io/phonopy/changelog.html
---
 pkgs/development/python-modules/phonopy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phonopy/default.nix b/pkgs/development/python-modules/phonopy/default.nix
index bb707cd2664a..6b5a70f2d7d6 100644
--- a/pkgs/development/python-modules/phonopy/default.nix
+++ b/pkgs/development/python-modules/phonopy/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phonopy";
-  version = "4.4.0";
+  version = "4.7.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     owner = "phonopy";
     repo = "phonopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w31B4/o/lo/0LIfrn7DR2cJ2OY6Pfe4zAMgcQfJ2q1g=";
+    hash = "sha256-3KbyMF/LLCuuNHy/rX6+eSmH4Vhbkoa2iAxHj8aDjPA=";
   };
 
   postPatch = ''
