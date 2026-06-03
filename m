From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyutil: 3.3.6 -> 3.4.1
Date: Wed, 03 Jun 2026 11:55:30 +0000
Message-ID: <527527.patch.9c19c6e66f2b@nixpkgs.nixlore.dev>
In-Reply-To: <527527@nixpkgs.nixlore.dev>
References: <527527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527527/commits/9c19c6e66f2b925f3074bf0c51e0d9f3273729d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyutil/default.nix b/pkgs/development/python-modules/pyutil/default.nix
index 64ce8a20fdeb..03ef8b58d741 100644
--- a/pkgs/development/python-modules/pyutil/default.nix
+++ b/pkgs/development/python-modules/pyutil/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "pyutil";
-  version = "3.3.6";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XcPWu5xbq6u10Ldz4JQEXXVxLos0ry0psOKGAmaCZ8A=";
+    hash = "sha256-8RHsCEieQ3/uHPkNai+sUBR2hDJAVrYy5DMlp6YRw6c=";
   };
 
   prePatch = lib.optionalString isPyPy ''
