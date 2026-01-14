From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.uranium: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 01:47:02 +0000
Message-ID: <479906.patch.de26fa9c9217@nixpkgs.nixlore.dev>
In-Reply-To: <479906@nixpkgs.nixlore.dev>
References: <479906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479906/commits/de26fa9c92177c8ccd1ea527ac594d9df6a46789
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uranium/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/uranium/default.nix b/pkgs/development/python-modules/uranium/default.nix
index 96ce10f8da79..91bd77e10dc2 100644
--- a/pkgs/development/python-modules/uranium/default.nix
+++ b/pkgs/development/python-modules/uranium/default.nix
@@ -12,7 +12,6 @@
   cryptography,
   doxygen,
   gettext,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -27,8 +26,6 @@ buildPythonPackage rec {
     hash = "sha256-SE9xqrloPXIRTJiiqUdRKFmb4c0OjmJK5CMn6VXMFmk=";
   };
 
-  disabled = pythonOlder "3.5.0";
-
   buildInputs = [
     python
     gettext
