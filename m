From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-dso: 2.12.3 -> 2.12.4
Date: Sun, 30 Aug 2026 12:42:32 +0000
Message-ID: <558010.patch.d7c69154d99d@nixpkgs.nixlore.dev>
In-Reply-To: <558010@nixpkgs.nixlore.dev>
References: <558010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558010/commits/d7c69154d99d62120186f09d3699e5e66df42e5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools-dso/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-dso/default.nix b/pkgs/development/python-modules/setuptools-dso/default.nix
index 4c506a4d9547..2e6b9414815c 100644
--- a/pkgs/development/python-modules/setuptools-dso/default.nix
+++ b/pkgs/development/python-modules/setuptools-dso/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "setuptools-dso";
-  version = "2.12.3";
+  version = "2.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "epics-base";
     repo = "setuptools_dso";
     tag = version;
-    hash = "sha256-M2Gca1QA9fuSvnzKLqY/RaN+NBRAiThl0tkdMbrhGVo=";
+    hash = "sha256-oCu+TDLss2Q8mbyun7O5IElnwFUCJPCgNwl2mcYYieU=";
   };
 
   build-system = [ setuptools ];
