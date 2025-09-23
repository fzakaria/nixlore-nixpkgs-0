From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/99] python3Packages.pysvn: supports Python 3.13
Date: Tue, 23 Sep 2025 10:22:27 +0000
Message-ID: <445493.patch.0dc55f21e40b@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/0dc55f21e40be3b043848cfb48a78651380fcba3
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysvn/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index 715df8648b12..86b11fbad936 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchurl,
   python,
-  pythonAtLeast,
   apr,
   aprutil,
   bash,
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "1.9.23";
   pyproject = false;
 
-  disabled = pythonAtLeast "3.13";
-
   src = fetchurl {
     url = "mirror://sourceforge/project/pysvn/pysvn/V${version}/pysvn-${version}.tar.gz";
     hash = "sha256-ABru1nng1RaYfZwe0Z0NxE90rU/J2h/BhzUnvgrasCk=";
