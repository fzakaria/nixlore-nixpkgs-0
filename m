From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ustreamer: 6.56 -> 6.67
Date: Sun, 20 Sep 2026 19:46:24 +0000
Message-ID: <565322.patch.bcfea1da19e8@nixpkgs.nixlore.dev>
In-Reply-To: <565322@nixpkgs.nixlore.dev>
References: <565322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565322/commits/bcfea1da19e83dab26709f4d9adbffbdbf9a4a64
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/ustreamer/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
index 61abe3c6adea..56519b27253a 100644
--- a/pkgs/by-name/us/ustreamer/package.nix
+++ b/pkgs/by-name/us/ustreamer/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ustreamer";
-  version = "6.56";
+  version = "6.67";
 
   src = fetchFromGitHub {
     owner = "pikvm";
     repo = "ustreamer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-02mEZ14fwCrdmXUGhyKrkoo5IZ6/pDJZ/oREaZZe1RA=";
+    hash = "sha256-fIjvxgFiwpPJ2M8v5AxeRnm+7kofXozD5dEe6pIjczk=";
   };
 
   buildInputs = [
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       setuptools
       build
       pip
+      installer
     ]
   )
   ++ lib.optionals withSystemd [
