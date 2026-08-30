From: "Raphael Borun Das Gupta" <jj@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.pytest-rerunfailures:_16.4_?= =?utf-8?q?=E2=86=92_16.6?=
Date: Sun, 30 Aug 2026 10:00:58 +0000
Message-ID: <557958.patch.b848e60f1d2c@nixpkgs.nixlore.dev>
In-Reply-To: <557958@nixpkgs.nixlore.dev>
References: <557958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557958/commits/b848e60f1d2c3c0d7650c173919ec6aa7c9598d6
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream diff: https://github.com/pytest-dev/pytest-rerunfailures/compare/16.4...16.6

upstream changelog:
 * https://github.com/pytest-dev/pytest-rerunfailures/blob/16.5/CHANGES.rst#165-2026-08-13
 * https://github.com/pytest-dev/pytest-rerunfailures/blob/16.6/CHANGES.rst#166-2026-08-17
---
 .../python-modules/pytest-rerunfailures/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-rerunfailures/default.nix b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
index 373a009ab113..4fbf8c47e1b8 100644
--- a/pkgs/development/python-modules/pytest-rerunfailures/default.nix
+++ b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-rerunfailures";
-  version = "16.4";
+  version = "16.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-rerunfailures";
     tag = version;
-    hash = "sha256-wdUNGc50Yqrctc8OXBmgRwmHVjSeOq+ADRYcLtKSraM=";
+    hash = "sha256-VVoBE70KgEQ3NJlJBGFYyC1zPrTG06b92Mhp++yGoH0=";
   };
 
   build-system = [ setuptools ];
