From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.python-sat: 1.9.dev7 -> 1.9.dev13
Date: Thu, 13 Aug 2026 15:38:25 +0000
Message-ID: <552330.patch.4efa16eca68d@nixpkgs.nixlore.dev>
In-Reply-To: <552330@nixpkgs.nixlore.dev>
References: <552330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552330/commits/4efa16eca68d256ca46d417d181a092c5566e0d1
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index cbe768f894ab..62b53ddbf48b 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -20,7 +20,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "python-sat";
-  version = "1.9.dev7";
+  version = "1.9.dev13";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "python_sat";
-    hash = "sha256-UG+o4M/6j8AIMSjVeR9rjruaOkK7+Te6oMgKvVwaPDA=";
+    hash = "sha256-1zliaUP3/w8scfVMiPlxDs5++/QEOhQI1vfoB6u0/eQ=";
   };
 
   # The kissat source archive is not included in the repo and pysat attempts to
