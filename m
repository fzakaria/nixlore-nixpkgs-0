From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-yate: 0.5.0 -> 0.5.1
Date: Wed, 21 Oct 2026 05:56:42 +0000
Message-ID: <576699.patch.3b435c4c1fe3@nixpkgs.nixlore.dev>
In-Reply-To: <576699@nixpkgs.nixlore.dev>
References: <576699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576699/commits/3b435c4c1fe31bb2fd3d4521510b781ef45cf371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-yate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-yate/default.nix b/pkgs/development/python-modules/python-yate/default.nix
index 99c36b7cebb4..21db94623b36 100644
--- a/pkgs/development/python-modules/python-yate/default.nix
+++ b/pkgs/development/python-modules/python-yate/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-yate";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "eventphone";
     repo = "python-yate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/tlDme4RmO9XH5PNTvK2yVzbF+iDNeCY21nArq6NU+g=";
+    hash = "sha256-j+n3DwzCs4G6Ee9opnRopqTx528Uwcw+OIF8MFY8+5Q=";
   };
 
   build-system = [
