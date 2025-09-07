From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyquerylist: use tagged version
Date: Sun, 07 Sep 2025 11:40:32 +0000
Message-ID: <440901.patch.19c11d0dd27d@nixpkgs.nixlore.dev>
In-Reply-To: <440901@nixpkgs.nixlore.dev>
References: <440901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440901/commits/19c11d0dd27dbf890f12512a08f325ec674e80d1
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyquerylist/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
index 17560e05400f..559d2888d17f 100644
--- a/pkgs/development/python-modules/pyquerylist/default.nix
+++ b/pkgs/development/python-modules/pyquerylist/default.nix
@@ -7,20 +7,18 @@
   tabulate,
   coverage,
   flake8,
-  pytest,
   pytestCheckHook,
-  fetchpatch,
 }:
 buildPythonPackage rec {
   pname = "pyquerylist";
-  version = "0-unstable-2025-03-03";
+  version = "0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "markmuetz";
     repo = "pyquerylist";
     # no recent releases including the pytest rewrite
-    rev = "1de783a7eddbe0726c6bf49c90153f1130c18ef8";
+    tag = "v${version}";
     hash = "sha256-ZhXFnzCKhcFPH8ayxwnDucD6v4E1y0jIk+3SeARAHlw=";
   };
 
