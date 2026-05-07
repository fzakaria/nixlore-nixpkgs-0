From: "Reylak" <reylak@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2026-05-03 -> 0-unstable-2026-05-09
Date: Thu, 07 May 2026 12:48:47 +0000
Message-ID: <517671.patch.38a12373aab0@nixpkgs.nixlore.dev>
In-Reply-To: <517671@nixpkgs.nixlore.dev>
References: <517671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517671/commits/38a12373aab06fd80044214de6d45ab5d9571d8c
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index f86b3bfff276..43b46ac33bd8 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-05-03";
+  version = "0-unstable-2026-05-09";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "9467c77f0825f3f8156038ef1a03e27b6c727393";
-    hash = "sha256-hGr8KJcvLkluup5FN+MW7+ciuztgGO+SyTvKXYSHeIk=";
+    rev = "3e1bff213d2d59c2b36239b9668d3298d99ca3e5";
+    hash = "sha256-bQgC8wVONKTUpsqNz8FOD0ACRy7zbC9lnxtJqPU6P6o=";
   };
 
   dontConfigure = true;
@@ -114,7 +114,10 @@ llvmPackages_20.stdenv.mkDerivation {
     description = "Xbox 360 Emulator Research Project";
     homepage = "https://github.com/xenia-canary/xenia-canary";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ tuxy ];
+    maintainers = with lib.maintainers; [
+      tuxy
+      reylak
+    ];
     mainProgram = "xenia_canary";
     platforms = [ "x86_64-linux" ];
   };
