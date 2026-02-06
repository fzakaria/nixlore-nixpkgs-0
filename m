From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.numba: remove unused expression arguments
Date: Fri, 06 Feb 2026 16:13:22 +0000
Message-ID: <487673.patch.5c454db1f0ec@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/5c454db1f0ec930d397850eec0080f46af98d8d8
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numba/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 1c849c4765b1..cb85f56a40f4 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -1,10 +1,7 @@
 {
   lib,
   stdenv,
-  pythonAtLeast,
-  pythonOlder,
   fetchFromGitHub,
-  fetchpatch2,
   python,
   buildPythonPackage,
   setuptools,
