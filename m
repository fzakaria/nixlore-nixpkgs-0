From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libucontext: 1.5 -> 1.5.2
Date: Sat, 16 May 2026 17:38:01 +0000
Message-ID: <521035.patch.c23bd4aa0d25@nixpkgs.nixlore.dev>
In-Reply-To: <521035@nixpkgs.nixlore.dev>
References: <521035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521035/commits/c23bd4aa0d25f8616de4ee6bd6766ec5ab084aa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libucontext/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libucontext/package.nix b/pkgs/by-name/li/libucontext/package.nix
index 36c010c7218b..fbf483b414fa 100644
--- a/pkgs/by-name/li/libucontext/package.nix
+++ b/pkgs/by-name/li/libucontext/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libucontext";
-  version = "1.5";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "kaniini";
     repo = "libucontext";
     rev = "libucontext-${finalAttrs.version}";
-    hash = "sha256-asT0pV3s4L4zB2qtDJ+2XYxEP6agIEo1LtCuFeOjpRA=";
+    hash = "sha256-3UJmzoUgPfd2QijpGhIGmARbWClixjP5ifdH0DjEj/A=";
   };
 
   nativeBuildInputs = [
