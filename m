From: "E26D48B308C7C1C39CD3C3E686B35D9789EBE4A5" <thetoddluci0@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sqlparse: 0.6.0 -> 0.6.1 Fixes CVE-2026-112307 Fixes #577314
Date: Wed, 02 Dec 2026 14:49:47 +0000
Message-ID: <596653.patch.5a0b516be078@nixpkgs.nixlore.dev>
In-Reply-To: <596653@nixpkgs.nixlore.dev>
References: <596653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596653/commits/5a0b516be078b7d2577be2fb7915d9404bca47ef
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been declared the 'final release' upstream.
At some point, it may need to be pulled.

https://github.com/andialbrecht/sqlparse/commit/09dbe1eec31ed1b3cd05366748865f11ba427d32

(cherry picked from commit 7bcb83f4cddd657946cc67454e9d1778d26ed19b)
---
 pkgs/development/python-modules/sqlparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlparse/default.nix b/pkgs/development/python-modules/sqlparse/default.nix
index c6e5573c5b26..458323456fbc 100644
--- a/pkgs/development/python-modules/sqlparse/default.nix
+++ b/pkgs/development/python-modules/sqlparse/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "sqlparse";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ETw1x1Nlq5zJxyMdaMZCj7EcCF/I6esa1lm33b9s0rk=";
+    hash = "sha256-ynIlc/hI/y0w5A6jD1OhBLfep2NeqShYkSY+ssWPtuc=";
   };
 
   build-system = [ hatchling ];
