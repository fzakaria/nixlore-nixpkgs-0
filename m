From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyasn1: 0.6.1 -> 0.6.2
Date: Sat, 17 Jan 2026 15:41:46 +0000
Message-ID: <481061.patch.1b8c827a5d93@nixpkgs.nixlore.dev>
In-Reply-To: <481061@nixpkgs.nixlore.dev>
References: <481061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481061/commits/1b8c827a5d930380d838f4bc873181dfc110d8d1
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-23490.
Fixes #481007.

Changes:
https://github.com/pyasn1/pyasn1/releases/tag/v0.6.2
---
 pkgs/development/python-modules/pyasn1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyasn1/default.nix b/pkgs/development/python-modules/pyasn1/default.nix
index 6c5cefba7cd7..788939ad6a7e 100644
--- a/pkgs/development/python-modules/pyasn1/default.nix
+++ b/pkgs/development/python-modules/pyasn1/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "pyasn1";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-b1gNK92ENlOAgwrPRVUPJRFGn2c8tKWuOFejFwEosDQ=";
+    hash = "sha256-m1mislun5PgZfbdobAn7M+ZYuYM5+tuCbpUSYpAXgzs=";
   };
 
   nativeBuildInputs = [ setuptools ];
