From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.47 -> 0.3.48
Date: Sun, 11 Oct 2026 11:10:33 +0000
Message-ID: <572771.patch.569b627e57aa@nixpkgs.nixlore.dev>
In-Reply-To: <572771@nixpkgs.nixlore.dev>
References: <572771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572771/commits/569b627e57aa74604340bfd18bfc9af15bf4dd30
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 459a4c62b088..fd15a6d1cfa8 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.47";
+  version = "0.3.48";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-7jWcmB83PXTliGnZQY4vNuMJVGL0+6weVNjcP6x6RCY=";
+    hash = "sha256-kfq8io7EQAcTm6Z5sVr7Y2MHxcDYWK7TWDtERaeP1GA=";
   };
 
   build-system = [ setuptools ];
