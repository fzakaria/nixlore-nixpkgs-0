From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.50 -> 0.3.51
Date: Sun, 01 Nov 2026 23:15:21 +0000
Message-ID: <581991.patch.284d0b886da4@nixpkgs.nixlore.dev>
In-Reply-To: <581991@nixpkgs.nixlore.dev>
References: <581991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581991/commits/284d0b886da4e8b12b03f8af1296308d617c25cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index d60ec2ffed2d..c0cb0047502c 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.50";
+  version = "0.3.51";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-iSu8+azxhl0XM7KdKa9m7lWYrKC2dFjtZVJgz9og2Sc=";
+    hash = "sha256-5ZX74AKuuUWCxH8ALLQn8epjmrl9E8kJyILvA4aMmAQ=";
   };
 
   build-system = [ setuptools ];
