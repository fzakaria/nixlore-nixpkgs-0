From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] python3Packages.future-fstrings: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:56 +0000
Message-ID: <479910.patch.54c52cd27db9@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/54c52cd27db98393610c49edc516b88d9311e5d3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/future-fstrings/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/future-fstrings/default.nix b/pkgs/development/python-modules/future-fstrings/default.nix
index 6e2782b698ee..949532f3a24a 100644
--- a/pkgs/development/python-modules/future-fstrings/default.nix
+++ b/pkgs/development/python-modules/future-fstrings/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -25,6 +24,5 @@ buildPythonPackage rec {
     mainProgram = "future-fstrings-show";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nyanloutre ];
-    broken = pythonOlder "3.6"; # dependency tokenize-rt not packaged
   };
 }
