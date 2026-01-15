From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.numba: unmark disabled
Date: Thu, 15 Jan 2026 07:40:26 +0000
Message-ID: <480276.patch.8e7ccadf318a@nixpkgs.nixlore.dev>
In-Reply-To: <480276@nixpkgs.nixlore.dev>
References: <480276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480276/commits/8e7ccadf318acda6cf989a94e68b0160f314a6a4
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numba/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 32c45c2f56c0..8ef25f126700 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -37,8 +37,6 @@ buildPythonPackage rec {
   pname = "numba";
   pyproject = true;
 
-  disabled = pythonOlder "3.10" || pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "numba";
     repo = "numba";
