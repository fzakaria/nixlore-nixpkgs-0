From: "Danylo Kondratiev" <danylo@posteo.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guile-srfi-145: 0-unstable-2023-06-04 -> 0-unstable-2025-08-11
Date: Sun, 22 Mar 2026 10:45:15 +0000
Message-ID: <502169.patch.30f607a2cc4e@nixpkgs.nixlore.dev>
In-Reply-To: <502169@nixpkgs.nixlore.dev>
References: <502169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502169/commits/30f607a2cc4e237fc8c1040216f86ee56cfbe9e9
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-srfi-145/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/guile-srfi-145/package.nix b/pkgs/by-name/gu/guile-srfi-145/package.nix
index c8b48bbb2bb4..822101d5468b 100644
--- a/pkgs/by-name/gu/guile-srfi-145/package.nix
+++ b/pkgs/by-name/gu/guile-srfi-145/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "guile-srfi-145";
-  version = "0-unstable-2023-06-04";
+  version = "0-unstable-2025-08-11";
 
   src = fetchFromCodeberg {
     owner = "rgherdt";
     repo = "srfi";
-    rev = "e598c28eb78e9c3e44f5c3c3d997ef28abb6f32e";
-    hash = "sha256-kvM2v/nDou0zee4+qcO5yN2vXt2y3RUnmKA5S9iKFE0=";
+    rev = "1f78a684e73c8d82fdd116716e341bc177e8d229";
+    hash = "sha256-mVIAg3QrH6+0VFWZ22KHGhxMn8lRYHj154b7YQf+maE=";
   };
 
   strictDeps = true;
