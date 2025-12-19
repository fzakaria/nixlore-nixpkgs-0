From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terser: 5.44.0 -> 5.44.1
Date: Fri, 19 Dec 2025 13:07:47 +0000
Message-ID: <472373.patch.d2bd0441e0a9@nixpkgs.nixlore.dev>
In-Reply-To: <472373@nixpkgs.nixlore.dev>
References: <472373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472373/commits/d2bd0441e0a912aa59f283009eae268b16f7f3cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terser/package.nix b/pkgs/by-name/te/terser/package.nix
index df6fb3fe9ddd..dbf14ae38e94 100644
--- a/pkgs/by-name/te/terser/package.nix
+++ b/pkgs/by-name/te/terser/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "terser";
-  version = "5.44.0";
+  version = "5.44.1";
 
   src = fetchFromGitHub {
     owner = "terser";
     repo = "terser";
     rev = "v${version}";
-    hash = "sha256-3dYczeq3ZGzA4E07lJfuR7039U+LaxVbWGlfMF9+iiY=";
+    hash = "sha256-Z4ZdCSGqyu7jjpLgHEZCvrZj+IsqEbdcjATdy80TnC8=";
   };
 
-  npmDepsHash = "sha256-jec/XyYDGhvl3fngG/HGJMI1G5JtYuZi/pJFrZuir+A=";
+  npmDepsHash = "sha256-Zmbh/NMriZtkYpFd5hCJo+nPrKTrqYfh3W+sZpopBHM=";
 
   meta = {
     description = "JavaScript parser, mangler and compressor toolkit for ES6+";
