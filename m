From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uhooapi: 1.2.6 -> 1.2.7
Date: Tue, 03 Mar 2026 00:55:38 +0000
Message-ID: <496039.patch.fba1a466ca37@nixpkgs.nixlore.dev>
In-Reply-To: <496039@nixpkgs.nixlore.dev>
References: <496039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496039/commits/fba1a466ca37136e7b2783b35c16d01c39242f22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uhooapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uhooapi/default.nix b/pkgs/development/python-modules/uhooapi/default.nix
index edb18bd3354c..a6598f54644a 100644
--- a/pkgs/development/python-modules/uhooapi/default.nix
+++ b/pkgs/development/python-modules/uhooapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uhooapi";
-  version = "1.2.6";
+  version = "1.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getuhoo";
     repo = "uhooapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DEb54ZoYe9CaxpCoQVpqbQlaZkDLuqRAjiu8SqiI6b0=";
+    hash = "sha256-3t9c4KomP5aQlU80AeQ5FK7XtgLWs7PdeDIwscf+k3g=";
   };
 
   build-system = [ setuptools ];
