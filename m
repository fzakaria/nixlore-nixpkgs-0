From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gremlinpython: 3.7.3 -> 3.7.4
Date: Mon, 25 Aug 2025 11:08:34 +0000
Message-ID: <436746.patch.9ee2fbf9ba25@nixpkgs.nixlore.dev>
In-Reply-To: <436746@nixpkgs.nixlore.dev>
References: <436746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436746/commits/9ee2fbf9ba25c8b6336a4cb7db3778df67bf2138
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gremlinpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
index 78effa31c6cb..57a53d32d22c 100644
--- a/pkgs/development/python-modules/gremlinpython/default.nix
+++ b/pkgs/development/python-modules/gremlinpython/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   __structuredAttrs = true;
 
   pname = "gremlinpython";
-  version = "3.7.3";
+  version = "3.7.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "apache";
     repo = "tinkerpop";
     tag = version;
-    hash = "sha256-Yc0l3kE+6dM9v4QUZPFpm/yjDCrqVO35Vy5srEjAExE=";
+    hash = "sha256-cN33ZyNVNiV45qWqG9eSjCCV84s2Q5pTXkg7Htcq4Gs=";
   };
 
   sourceRoot = "${src.name}/gremlin-python/src/main/python";
