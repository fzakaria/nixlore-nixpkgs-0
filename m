From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] objfw: 1.3.2 -> 1.4.1
Date: Mon, 08 Sep 2025 09:21:41 +0000
Message-ID: <441156.patch.0eb7812dde0e@nixpkgs.nixlore.dev>
In-Reply-To: <441156@nixpkgs.nixlore.dev>
References: <441156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441156/commits/0eb7812dde0eefe134d02b79292b03c6ee2a23ba
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 0ddcc1fc0795..40df05bfa27b 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -3,7 +3,7 @@
   autogen,
   automake,
   clangStdenv,
-  fetchfossil,
+  fetchgit,
   lib,
   objfw,
   writeTextDir,
@@ -11,12 +11,12 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "objfw";
-  version = "1.3.2";
+  version = "1.4.1";
 
-  src = fetchfossil {
-    url = "https://objfw.nil.im/home";
-    rev = "${finalAttrs.version}-release";
-    hash = "sha256-cFYsiNG60FyDXAeiuBZn/u/1dEawVAxF7EDFBZRYt7w=";
+  src = fetchgit {
+    url = "https://git.nil.im/ObjFW/ObjFW";
+    tag = "${finalAttrs.version}-release";
+    hash = "sha256-XR0i8XEbWPIWRnfxtqOIrpAlM8DDiu/mvP63hvdDAK4=";
   };
 
   nativeBuildInputs = [
