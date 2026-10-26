From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 5.0.8 -> 5.0.9
Date: Mon, 26 Oct 2026 02:26:03 +0000
Message-ID: <579053.patch.4d23e0f74195@nixpkgs.nixlore.dev>
In-Reply-To: <579053@nixpkgs.nixlore.dev>
References: <579053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579053/commits/4d23e0f741954a822c548eb6b636e53687828284
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/blob/5.0.9/CHANGELOG.md
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index c1f09000234a..b4f7bfff7e68 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "5.0.8";
+  version = "5.0.9";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-G0ioaMyXuOUHci7MKW1/qX+sLYGinUvvYT4UDA8f75Q=";
+    hash = "sha256-Q4cv9pIyJ6kjGgIZWQxICgrFR2/hO/YgMAAw/8H8rDo=";
   };
 
-  npmDepsHash = "sha256-xv9oSonO8nKMmPl5pG+je7pHqEY6OpUJ3NMreD4JF/8=";
+  npmDepsHash = "sha256-2gL6bR6L7DQ6YBQ8TQJj48gE3RvtX0r66a966ylusIw=";
 
   postPatch =
     let
