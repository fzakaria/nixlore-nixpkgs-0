From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.numba: remove unused expression arguments
Date: Sun, 25 Jan 2026 11:42:56 +0000
Message-ID: <483617.patch.2b81474de188@nixpkgs.nixlore.dev>
In-Reply-To: <483617@nixpkgs.nixlore.dev>
References: <483617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483617/commits/2b81474de188ecec099d613eefad9752b7208058
X-GitHub-Login: doronbehar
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
