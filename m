From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xemu: 0.8.96 -> 0.8.97
Date: Sun, 07 Sep 2025 10:58:40 +0000
Message-ID: <440881.patch.d5f144f4b1d2@nixpkgs.nixlore.dev>
In-Reply-To: <440881@nixpkgs.nixlore.dev>
References: <440881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440881/commits/d5f144f4b1d265b9c14c092108918062a9e93a66
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/xe/xemu/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index 049f0987f99e..d90e3c422122 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xemu";
-  version = "0.8.96";
+  version = "0.8.97";
 
   src = fetchFromGitHub {
     owner = "xemu-project";
     repo = "xemu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-42DnlnaSWVazmct9AL1/QaVqNgYe5NCMVHRJY6axo98=";
+    hash = "sha256-t2hMuRiwgFjqOIfEF+QSQPHa2iDjkDUA1KBzyAieY9k=";
     fetchSubmodules = true;
 
     # also fetch required git submodules
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ (with python3Packages; [
     python
     pyyaml
+    distlib
   ]);
 
   buildInputs = [
