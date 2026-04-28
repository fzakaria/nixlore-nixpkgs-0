From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyslim: 1.1.0 -> 1.1.1
Date: Tue, 28 Apr 2026 23:08:28 +0000
Message-ID: <514583.patch.c23f61c486db@nixpkgs.nixlore.dev>
In-Reply-To: <514583@nixpkgs.nixlore.dev>
References: <514583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514583/commits/c23f61c486db83a1cf96ea8875bffbc7518ad2de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
index 494f026008db..48c20a42ca21 100644
--- a/pkgs/development/python-modules/pyslim/default.nix
+++ b/pkgs/development/python-modules/pyslim/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pyslim";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-T0ES0a7B4yTIUMXQgDEiIjxFJfZNmA7euTpa7JmryQU=";
+    hash = "sha256-XPwEQnzdPflPsUm6UR5nTCISxYH28x6UIhcfqYupo5k=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
