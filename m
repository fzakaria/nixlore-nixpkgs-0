From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.setuptools-git-versioning: 3.0.1 -> 3.1.0
Date: Sun, 09 Aug 2026 15:22:15 +0000
Message-ID: <550827.patch.8f52eb97a274@nixpkgs.nixlore.dev>
In-Reply-To: <550827@nixpkgs.nixlore.dev>
References: <550827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550827/commits/8f52eb97a27492f4407710d98428e0886e1eb116
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dolfinus/setuptools-git-versioning/compare/v3.0.1...v3.1.0

Changelog: https://setuptools-git-versioning.readthedocs.io/en/stable/changelog/3.1.x.html
---
 .../python-modules/setuptools-git-versioning/default.nix    | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index 0c36b17736b6..abadfc304d10 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -11,20 +11,21 @@
   pytestCheckHook,
   pytest-rerunfailures,
   pytest-xdist,
+  scikit-build-core,
   setuptools,
   tomli-w,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "setuptools-git-versioning";
-  version = "3.0.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dolfinus";
     repo = "setuptools-git-versioning";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rAJ9OvSKhQ3sMN5DlUg2tfR42Ae7jjz9en3gfRnXb3I=";
+    hash = "sha256-d6d8taSSAjvirivf1WaEICq0XbrYQzC2LB//LpGpHhI=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
@@ -49,6 +50,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     pytest-rerunfailures
     pytest-xdist
+    scikit-build-core
     tomli-w
   ];
 
