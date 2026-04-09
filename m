From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crawl: 0.33.1 -> 0.34.1
Date: Thu, 09 Apr 2026 19:39:16 +0000
Message-ID: <508413.patch.a2d7928bbf14@nixpkgs.nixlore.dev>
In-Reply-To: <508413@nixpkgs.nixlore.dev>
References: <508413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508413/commits/a2d7928bbf14fcfab5507d0f581a44dcf575b9cf
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crawl/crawl/releases/tag/0.34.1
---
 pkgs/by-name/cr/crawl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cr/crawl/package.nix b/pkgs/by-name/cr/crawl/package.nix
index 1e5a9d4cdcba..4369a521388f 100644
--- a/pkgs/by-name/cr/crawl/package.nix
+++ b/pkgs/by-name/cr/crawl/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   which,
   sqlite,
-  lua5_1,
+  lua5_4,
   perl,
   python3,
   zlib,
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "crawl${lib.optionalString tileMode "-tiles"}";
-  version = "0.33.1";
+  version = "0.34.1";
 
   src = fetchFromGitHub {
     owner = "crawl";
     repo = "crawl";
     rev = version;
-    hash = "sha256-GXrYLGoQ1UwDHs+kLLcaBNpJ2BVMv4NhmpyfNFxPmg8=";
+    hash = "sha256-exntfZbGEDBwFA8AHhOoBPIXw/MDrHx5oxrxPDixpCc=";
   };
 
   # Patch hard-coded paths and remove force library builds
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
 
   # Still unstable with luajit
   buildInputs = [
-    lua5_1
+    lua5_4
     zlib
     sqlite
     ncurses
