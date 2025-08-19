From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyslim: 1.0.4 -> 1.1.0
Date: Tue, 19 Aug 2025 06:50:31 +0000
Message-ID: <434917.patch.4451b230eb87@nixpkgs.nixlore.dev>
In-Reply-To: <434917@nixpkgs.nixlore.dev>
References: <434917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434917/commits/4451b230eb8734b804a2b138c55f8f043ef9a80b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
index 4d26124cdafb..b6dca995d12f 100644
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
