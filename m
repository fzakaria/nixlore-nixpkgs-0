From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/99] python3Packages.pyslim: 1.0.4 -> 1.1.0
Date: Tue, 23 Sep 2025 10:22:35 +0000
Message-ID: <445493.patch.e2b7a8a02ce2@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/e2b7a8a02ce2142356781836092d5930dbb13911
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
index ae0755440694..250f4e5b8a32 100644
--- a/pkgs/development/python-modules/pyslim/default.nix
+++ b/pkgs/development/python-modules/pyslim/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "pyslim";
-  version = "1.0.4";
+  version = "1.1.0";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-valAhPEVZNv/IYe85a88SGE+2/9O1omvBywz/HeeRco=";
+    hash = "sha256-T0ES0a7B4yTIUMXQgDEiIjxFJfZNmA7euTpa7JmryQU=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
