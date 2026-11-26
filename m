From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gpac-unstable: 26.07.0-unstable-2026-08-04 -> 26.07.0-unstable-2026-11-06
Date: Thu, 26 Nov 2026 13:17:34 +0000
Message-ID: <593623.patch.86b116bb2e0f@nixpkgs.nixlore.dev>
In-Reply-To: <593623@nixpkgs.nixlore.dev>
References: <593623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593623/commits/86b116bb2e0f3971f747dc16e15cfa19d8efa388
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 440d7a4e50133dcfb91a844486e13e784b4c04f2)
---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index f4ca21c8cd54..1c024506368e 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -53,12 +53,12 @@ let
     };
   };
   unstable = {
-    version = "26.07.0-unstable-2026-08-04";
+    version = "26.07.0-unstable-2026-11-06";
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
-      rev = "014bb6de5136e9466f6339486901db4d46570784";
-      hash = "sha256-Uj3+CH2xkw504A2LUmruQ5vdQXhGqKY7Lx1Yp5263J0=";
+      rev = "1b47f9e82a7cad2de292f5ce1e9517fa8c1fc5e2";
+      hash = "sha256-vBdDUI7/d32E55LFw8rKlNcY6bVOYIMGpF7yNQsCCzI=";
     };
     updateScript = unstableGitUpdater {
       tagFormat = "v*";
