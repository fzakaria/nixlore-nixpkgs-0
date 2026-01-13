From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.tubes: remove unused dependency
Date: Tue, 13 Jan 2026 23:44:43 +0000
Message-ID: <479867.patch.c0d1effd7ca2@nixpkgs.nixlore.dev>
In-Reply-To: <479867@nixpkgs.nixlore.dev>
References: <479867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479867/commits/c0d1effd7ca2562b247b3f0a3bf4c56d47571ae9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tubes/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
index 667863d985cb..34e6b395de89 100644
--- a/pkgs/development/python-modules/tubes/default.nix
+++ b/pkgs/development/python-modules/tubes/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   python,
-  characteristic,
   six,
   twisted,
 }:
@@ -21,7 +20,6 @@ buildPythonPackage {
   };
 
   propagatedBuildInputs = [
-    characteristic
     six
     twisted
   ];
