From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: 2.37.2 -> 2.38.0
Date: Thu, 19 Nov 2026 17:54:33 +0000
Message-ID: <590536.patch.163531fba996@nixpkgs.nixlore.dev>
In-Reply-To: <590536@nixpkgs.nixlore.dev>
References: <590536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590536/commits/163531fba99642fd74dcc6b08789f97b15709fe5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/client.nix  | 2 +-
 pkgs/by-name/au/audiobookshelf/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index 24340cc256f3..75deac2af3ed 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
 
   sourceRoot = "${src.name}/client";
 
-  npmDepsHash = "sha256-mQSppjp21z+xqLZekI/0qJ1gtLhX3L2CyC6e/l9COL4=";
+  npmDepsHash = "sha256-mx2THzujOqlHtQhX4xYOguDiL7ld6oQMWyTOaYyvw6A=";
 
   env.ROUTER_BASE_PATH = routerBasePath;
 
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index d115a4553966..96e8e348a994 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -18,16 +18,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "audiobookshelf";
-  version = "2.37.2";
+  version = "2.38.0";
 
   src = fetchFromGitHub {
     owner = "advplyr";
     repo = "audiobookshelf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GnXWG+8tb/clX6rpw4x1c5Usl28jKLEhuMFiAG+fCec=";
+    hash = "sha256-A7kJ2P0v/CplAZVt1O9BdEWLiZOTf8RKTrD7vMMSOaM=";
   };
 
-  npmDepsHash = "sha256-wF3PMYN+nymE6VktHtKcdLhSkeE4e04nGcRQJhYHG4c=";
+  npmDepsHash = "sha256-wM/l/CUcf7ajyHG623VpJlte68I/6Vhwbr4L90K+ORM=";
 
   nodejs = nodejs_24;
 
