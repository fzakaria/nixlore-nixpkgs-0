From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylacus: 1.26.0 -> 1.27.0
Date: Sun, 25 Oct 2026 09:16:01 +0000
Message-ID: <578703.patch.1788d7fe9d7c@nixpkgs.nixlore.dev>
In-Reply-To: <578703@nixpkgs.nixlore.dev>
References: <578703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578703/commits/1788d7fe9d7c1a9fe1baae25a6d3ae296c79648e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/PyLacus/compare/v1.26.0...v1.27.0

Changelog: https://github.com/ail-project/PyLacus/releases/tag/v1.27.0
---
 pkgs/development/python-modules/pylacus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylacus/default.nix b/pkgs/development/python-modules/pylacus/default.nix
index c60fcdc6adf5..ba768ba4f1f9 100644
--- a/pkgs/development/python-modules/pylacus/default.nix
+++ b/pkgs/development/python-modules/pylacus/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylacus";
-  version = "1.26.0";
+  version = "1.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "PyLacus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C6mVGmvchtD/HL9gJJUF57PmGVbfD4P354MtaiD7hQY=";
+    hash = "sha256-4plXvT5L4PgfKzOq45yZWgV88XsX+Qm2LqpDt4V2Hls=";
   };
 
   build-system = [ poetry-core ];
