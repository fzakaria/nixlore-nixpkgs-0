From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-book-theme: 1.1.4 -> 1.2.0
Date: Mon, 23 Mar 2026 05:08:32 +0000
Message-ID: <502404.patch.973ab1a49faa@nixpkgs.nixlore.dev>
In-Reply-To: <502404@nixpkgs.nixlore.dev>
References: <502404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502404/commits/973ab1a49faa22e5d09bc05befcc0bd3e62c1298
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-book-theme/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-book-theme/default.nix b/pkgs/development/python-modules/sphinx-book-theme/default.nix
index 2bac99cef6c1..8bf1b75edb99 100644
--- a/pkgs/development/python-modules/sphinx-book-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-book-theme/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "sphinx-book-theme";
-  version = "1.1.4";
+  version = "1.2.0";
 
   format = "wheel";
 
@@ -19,10 +19,10 @@ buildPythonPackage rec {
     dist = "py3";
     python = "py3";
     pname = "sphinx_book_theme";
-    hash = "sha256-hDs/XIaEZA9KLQGr0pi+tmRS0bI5TNnvW+Xr1WQOoOE=";
+    hash = "sha256-cJYF0wjhmRxe8M8ZxIHb6QhLYoUuMX+vq3Q4Kg7nzPo=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     pydata-sphinx-theme
     sphinx
   ];
