From: "Raphael Borun Das Gupta" <jj@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_032/100]_python3Packages.pytest-rerunfailures:_16.6_?= =?utf-8?q?=E2=86=92_16.7?=
Date: Mon, 16 Nov 2026 08:24:13 +0000
Message-ID: <588926.patch.a121b94f2697@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/a121b94f26979b8f09d16ca4f3b4a2b73bd7a76e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream diff: https://github.com/pytest-dev/pytest-rerunfailures/compare/16.6...16.7

upstream changelog:
 * https://github.com/pytest-dev/pytest-rerunfailures/blob/16.7/CHANGES.rst#167-2026-09-17
---
 .../python-modules/pytest-rerunfailures/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-rerunfailures/default.nix b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
index 4fbf8c47e1b8..301f235ed58a 100644
--- a/pkgs/development/python-modules/pytest-rerunfailures/default.nix
+++ b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-rerunfailures";
-  version = "16.6";
+  version = "16.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-rerunfailures";
     tag = version;
-    hash = "sha256-VVoBE70KgEQ3NJlJBGFYyC1zPrTG06b92Mhp++yGoH0=";
+    hash = "sha256-p81k2gT9YZ0Ic696B4nZZS05Tfbzc7qyNzwl++QmKAI=";
   };
 
   build-system = [ setuptools ];
