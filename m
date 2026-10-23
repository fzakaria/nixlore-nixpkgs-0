From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: 2.37.1 -> 2.37.2
Date: Fri, 23 Oct 2026 23:34:18 +0000
Message-ID: <578084.patch.2a2cde8d1174@nixpkgs.nixlore.dev>
In-Reply-To: <578084@nixpkgs.nixlore.dev>
References: <578084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578084/commits/2a2cde8d11741d10d0f7c3804962cea1e2d5b36d
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/client.nix  | 2 +-
 pkgs/by-name/au/audiobookshelf/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index a72cc50e62bc..24340cc256f3 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
 
   sourceRoot = "${src.name}/client";
 
-  npmDepsHash = "sha256-Rvy/bULWyVkGthfpIGkTMO8Lv1miywwea7jLODfm54Y=";
+  npmDepsHash = "sha256-mQSppjp21z+xqLZekI/0qJ1gtLhX3L2CyC6e/l9COL4=";
 
   env.ROUTER_BASE_PATH = routerBasePath;
 
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 9562f7ecd51e..4c288956ba1f 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -15,16 +15,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "audiobookshelf";
-  version = "2.37.1";
+  version = "2.37.2";
 
   src = fetchFromGitHub {
     owner = "advplyr";
     repo = "audiobookshelf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rTn64PrGPSKwDbsQmzvdSRa7UQEV1f2xXaYGtcVfrpk=";
+    hash = "sha256-GnXWG+8tb/clX6rpw4x1c5Usl28jKLEhuMFiAG+fCec=";
   };
 
-  npmDepsHash = "sha256-xHjZ3E1DGeb5NueP67hEX3vHH0Qlk4LTeZkMEFBhGyE=";
+  npmDepsHash = "sha256-wF3PMYN+nymE6VktHtKcdLhSkeE4e04nGcRQJhYHG4c=";
 
   nodejs = nodejs_24;
 
