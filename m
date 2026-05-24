From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove shlok
Date: Sun, 24 May 2026 19:13:08 +0000
Message-ID: <523732.patch.869cc21cd242@nixpkgs.nixlore.dev>
In-Reply-To: <523732@nixpkgs.nixlore.dev>
References: <523732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523732/commits/869cc21cd242490997637e214bf26fa0953a3f10
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ------
 .../haskell-modules/configuration-hackage2nix/main.yaml     | 3 ---
 pkgs/development/haskell-modules/hackage-packages.nix       | 2 --
 3 files changed, 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d76df1c0daa5..d4355eb7f6b1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25303,12 +25303,6 @@
     githubId = 487050;
     name = "Shea Levy";
   };
-  shlok = {
-    email = "sd-nix-maintainer@quant.is";
-    github = "shlok";
-    githubId = 3000933;
-    name = "Shlok Datye";
-  };
   shmish111 = {
     email = "shmish111@gmail.com";
     github = "shmish111";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 0924661fe0d3..f40d8cc15fa2 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -453,9 +453,6 @@ package-maintainers:
     - massiv
     - massiv-io
     - massiv-test
-  shlok:
-    - streamly-archive
-    - streamly-lmdb
   slotThe:
     - X11
     - X11-xft
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d47d0a777596..da160a445ab3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -669605,7 +669605,6 @@ self: {
       description = "Stream data from archives using the streamly library";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       hydraPlatforms = lib.platforms.none;
-      maintainers = [ lib.maintainers.shlok ];
       broken = true;
     }
   ) { archive = null; };
@@ -670069,7 +670068,6 @@ self: {
       description = "Stream data to or from LMDB databases using the streamly library";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       hydraPlatforms = lib.platforms.none;
-      maintainers = [ lib.maintainers.shlok ];
       broken = true;
     }
   ) { inherit (pkgs) lmdb; };
