From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-unrar: fix build error
Date: Mon, 24 Aug 2026 23:07:59 +0000
Message-ID: <556246.patch.376f75d68a62@nixpkgs.nixlore.dev>
In-Reply-To: <556246@nixpkgs.nixlore.dev>
References: <556246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556246/commits/376f75d68a621ac921ebccc2b742ca1bf4792a53
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-unrar/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
index 1b1244d90e59..8ca834799f11 100644
--- a/pkgs/development/python-modules/python-unrar/default.nix
+++ b/pkgs/development/python-modules/python-unrar/default.nix
@@ -9,13 +9,12 @@
   setuptools,
 }:
 buildPythonPackage rec {
-  pname = "python-unrar";
+  pname = "unrar";
   version = "0.4";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "unrar";
-    inherit version;
+    inherit pname version;
     hash = "sha256-skRHpbkwJL5gDvglVmi6I6MPRRF2V3tpFVnqE1n30WQ=";
   };
 
