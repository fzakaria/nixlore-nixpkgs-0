From: "LTAR" <rafaelbautista0611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inir: init at 2.33.0
Date: Wed, 07 Oct 2026 02:07:57 +0000
Message-ID: <571146.patch.a8ad6d8c8ff7@nixpkgs.nixlore.dev>
In-Reply-To: <571146@nixpkgs.nixlore.dev>
References: <571146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571146/commits/a8ad6d8c8ff755cacd90b268a89b572541e18e53
X-GitHub-Login: LATAR-web
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inir/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/in/inir/package.nix b/pkgs/by-name/in/inir/package.nix
index cfa90d05abf3..da52e9cde202 100644
--- a/pkgs/by-name/in/inir/package.nix
+++ b/pkgs/by-name/in/inir/package.nix
@@ -6,7 +6,6 @@
   python3,
   rsync,
   bash,
-  bc,
   coreutils,
   curl,
   deno,
@@ -19,7 +18,6 @@
   procps,
   ripgrep,
   systemd,
-  wget,
   xdg-user-dirs,
   xdg-utils,
   quickshell,
@@ -67,7 +65,6 @@ let
 
   runtimeDeps = [
     bash
-    bc
     coreutils
     curl
     deno
@@ -82,7 +79,6 @@ let
     ripgrep
     rsync
     systemd
-    wget
     xdg-user-dirs
     xdg-utils
     quickshell
@@ -121,7 +117,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "inir";
-  version = "2.32.0";
+  version = "2.33.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -129,8 +125,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "LATAR-web";
     repo = "inir";
-    rev = "dc8195889770b8303d6d6dfc0bc5172075137f6c";
-    hash = "sha256-H6CEIk26ccCN3/QpC4/YvTg3+kllKlF/Qo+C9y9NQZs=";
+    rev = "ca4a426df848e9c19d2b33a7c3358c3c93b6cbdd";
+    hash = "sha256-P8m/LrO3QFn/yzXOJrSo0npGKa0wnNxd3FaWLZvW4lk=";
   };
 
   nativeBuildInputs = [
