From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-fibers: 1.4.3 -> 2.0.0
Date: Sun, 01 Nov 2026 01:05:07 +0000
Message-ID: <581609.patch.7218902318c1@nixpkgs.nixlore.dev>
In-Reply-To: <581609@nixpkgs.nixlore.dev>
References: <581609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581609/commits/7218902318c114c1cac5ec36345dc02853729d88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-fibers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-fibers/package.nix b/pkgs/by-name/gu/guile-fibers/package.nix
index c22838c5418c..fc96eb0bf78b 100644
--- a/pkgs/by-name/gu/guile-fibers/package.nix
+++ b/pkgs/by-name/gu/guile-fibers/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-fibers";
-  version = "1.4.3";
+  version = "2.0.0";
 
   src = fetchFromCodeberg {
     owner = "guile";
     repo = "fibers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RiZYHnlvUd1/LAJ7YpOdoMFGpwtGsnp+aDQjxoBPCuA=";
+    hash = "sha256-8SjXDkJ6iokC4xld1bUhCx2OIlVZopWy+xlpUvh4HbU=";
   };
 
   strictDeps = true;
