From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pycketcasts: switch upstream to codeberg
Date: Thu, 29 Oct 2026 03:10:11 +0000
Message-ID: <580361.patch.e63fb3af267c@nixpkgs.nixlore.dev>
In-Reply-To: <580361@nixpkgs.nixlore.dev>
References: <580361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580361/commits/e63fb3af267c0940691ba14a6b0cf73d5a9b7f19
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pycketcasts/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pycketcasts/default.nix b/pkgs/development/python-modules/pycketcasts/default.nix
index d1b0e1b820d1..135efcac54b9 100644
--- a/pkgs/development/python-modules/pycketcasts/default.nix
+++ b/pkgs/development/python-modules/pycketcasts/default.nix
@@ -1,20 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   python-magic,
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "pycketcasts";
   version = "1.0.1";
   format = "setuptools";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "nwithan8";
     repo = "pycketcasts";
-    rev = version;
+    rev = "8211de74fada8854bb0775fac6780a2205bb7cf2";
     hash = "sha256-O4j89fE7fYPthhCH8b2gGskkelEA4mU6GvSbKIl+4Mk=";
   };
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to interact with PocketCast's unofficial API";
-    homepage = "https://github.com/nwithan8/pycketcasts";
+    homepage = "https://codeberg.org/nwithan8/pycketcasts";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
