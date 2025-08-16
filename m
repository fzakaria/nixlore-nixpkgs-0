From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python313Packages.emojis: remove disabled
Date: Sat, 16 Aug 2025 11:10:09 +0000
Message-ID: <434200.patch.e74dcbc48bc6@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/e74dcbc48bc653c04de7a262f003a132a8bed6b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emojis/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
index bed301cd7fa0..7b65487579dd 100644
--- a/pkgs/development/python-modules/emojis/default.nix
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  pythonOlder,
   unittestCheckHook,
   pkgs,
   lib,
@@ -15,8 +14,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  disabled = pythonOlder "3.4";
-
   src = fetchFromGitHub {
     owner = "alexandrevicenzi";
     repo = "emojis";
