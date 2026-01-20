From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.edward: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 06:52:57 +0000
Message-ID: <481858.patch.a377f9593da6@nixpkgs.nixlore.dev>
In-Reply-To: <481858@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858/commits/a377f9593da6c706e8abb23dc1724084bfd66cae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edward/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/edward/default.nix b/pkgs/development/python-modules/edward/default.nix
index 5ca81b8cca4b..2041bc1ce1da 100644
--- a/pkgs/development/python-modules/edward/default.nix
+++ b/pkgs/development/python-modules/edward/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy27,
-  pythonAtLeast,
   keras,
   numpy,
   scipy,
@@ -16,8 +14,6 @@ buildPythonPackage rec {
   version = "1.3.5";
   format = "setuptools";
 
-  disabled = !(isPy27 || pythonAtLeast "3.4");
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "3818b39e77c26fc1a37767a74fdd5e7d02877d75ed901ead2f40bd03baaa109f";
