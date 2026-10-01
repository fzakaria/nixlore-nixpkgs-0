From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flufl-lock: 9.1.0 -> 10.0.0
Date: Thu, 01 Oct 2026 03:15:13 +0000
Message-ID: <568867.patch.b1a39e362f2d@nixpkgs.nixlore.dev>
In-Reply-To: <568867@nixpkgs.nixlore.dev>
References: <568867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568867/commits/b1a39e362f2d0845ebb8e1e5972a19f35a6c0919
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flufl/lock.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flufl/lock.nix b/pkgs/development/python-modules/flufl/lock.nix
index 0cf5218ddfbc..d8b73146de18 100644
--- a/pkgs/development/python-modules/flufl/lock.nix
+++ b/pkgs/development/python-modules/flufl/lock.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "flufl-lock";
-  version = "9.1.0";
+  version = "10.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flufl_lock";
     inherit version;
-    hash = "sha256-jXPIjKt8mLeSZxApnBFivsfOJT+bnF8KLKgDf58kAjQ=";
+    hash = "sha256-TEJc7QKCewPuCaIkrCkt3jhFHgXsW/bdyTxapdVaQmc=";
   };
 
   build-system = [ hatchling ];
