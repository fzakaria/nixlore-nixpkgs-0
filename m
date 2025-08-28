From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ufoprocessor: 1.13.3 -> 1.14.1
Date: Thu, 28 Aug 2025 07:25:06 +0000
Message-ID: <437822.patch.3570896cecfd@nixpkgs.nixlore.dev>
In-Reply-To: <437822@nixpkgs.nixlore.dev>
References: <437822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437822/commits/3570896cecfd9e34d86149df6a0bfa24599e773f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufoprocessor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ufoprocessor/default.nix b/pkgs/development/python-modules/ufoprocessor/default.nix
index e848536d8c60..a9bcacc15869 100644
--- a/pkgs/development/python-modules/ufoprocessor/default.nix
+++ b/pkgs/development/python-modules/ufoprocessor/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "ufoprocessor";
-  version = "1.13.3";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1187g7xs6z8i2hzfkqhfd59qsdvzydqnmwhaz71nsi1zf5bw59gw";
+    sha256 = "sha256-/TjTzDWblBcbqNP9weTe/eIgas70+X11tIUDu4rAOwE=";
   };
 
   build-system = [ setuptools-scm ];
