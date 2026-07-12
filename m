From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylsp-mypy: 0.7.0 -> 0.8.0
Date: Sun, 12 Jul 2026 17:17:15 +0000
Message-ID: <541116.patch.e1b6b03edb21@nixpkgs.nixlore.dev>
In-Reply-To: <541116@nixpkgs.nixlore.dev>
References: <541116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541116/commits/e1b6b03edb218ce61bba4cc9af21ac805e71eb4e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes test failures on newer Mypy that only supports Python ≥ 3.10
---
 pkgs/development/python-modules/pylsp-mypy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
index 303995c0d783..0bf0967ca79f 100644
--- a/pkgs/development/python-modules/pylsp-mypy/default.nix
+++ b/pkgs/development/python-modules/pylsp-mypy/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylsp-mypy";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pylsp_mypy";
     inherit (finalAttrs) version;
-    hash = "sha256-6U9THUzlIyIsKvdHGr45bP60zDxLGB1URi+21VPh4LM=";
+    hash = "sha256-ANhur6TlRO6Bpzl57/GpmPvUDUrpwYIf6IAjMmp1bcI=";
   };
 
   build-system = [ setuptools ];
