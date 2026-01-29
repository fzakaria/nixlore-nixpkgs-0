From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mcl-cpp-utility-lib: 0.1.13-unstable-2025-03-16 -> 0.1.14
Date: Thu, 29 Jan 2026 17:50:12 +0000
Message-ID: <485097.patch.36371ef373c0@nixpkgs.nixlore.dev>
In-Reply-To: <485097@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097/commits/36371ef373c022e184c46b647a750a6f90fcbd99
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix b/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
index 20976f2c3e2b..eb4dc2b4c6c8 100644
--- a/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
+++ b/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
@@ -7,15 +7,15 @@
   fmt,
   catch2_3,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mcl";
-  version = "0.1.13-unstable-2025-03-16";
+  version = "0.1.14";
 
   src = fetchFromGitHub {
     owner = "azahar-emu";
     repo = "mcl";
-    rev = "7b08d83418f628b800dfac1c9a16c3f59036fbad";
-    hash = "sha256-uTOiOlMzKbZSjKjtVSqFU+9m8v8horoCq3wL0O2E8sI=";
+    tag = finalAttrs.version;
+    hash = "sha256-7lHOjlUvCQsct/pijn0M0OOG5LpExmXwB6kH+ostA2I=";
   };
 
   nativeBuildInputs = [
@@ -43,4 +43,4 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
-}
+})
