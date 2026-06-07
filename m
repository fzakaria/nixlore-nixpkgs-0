From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.update-copyright: remove isPy3k check
Date: Sun, 07 Jun 2026 21:12:55 +0000
Message-ID: <529259.patch.143c3517e707@nixpkgs.nixlore.dev>
In-Reply-To: <529259@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259/commits/143c3517e7079d919643a4671691ba0560f193fc
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/update-copyright/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
index 74f988e4cba8..f01052fe5623 100644
--- a/pkgs/development/python-modules/update-copyright/default.nix
+++ b/pkgs/development/python-modules/update-copyright/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
   setuptools,
 }:
 
@@ -13,8 +12,6 @@ buildPythonPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  disabled = !isPy3k;
-
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "update-copyright";
