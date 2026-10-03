From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.4.10 -> 18.5.1
Date: Sat, 03 Oct 2026 18:22:44 +0000
Message-ID: <569919.patch.7b3e94c83562@nixpkgs.nixlore.dev>
In-Reply-To: <569919@nixpkgs.nixlore.dev>
References: <569919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569919/commits/7b3e94c83562274f0210b4fb995c013c6238f9c2
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index f828203d1f82..ece4d77fa38a 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.4.10";
+  version = "18.5.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,12 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w61FLXu8E0d2fVT/HcSSJk1f2VJ0ruZDK0MtKKdqQeg=";
+    hash = "sha256-mEJU2kBFDVNAs11Kk8QXcsZGRzCGAaXNqU4Ins54+aI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-T6LvmmBbenf6zKZRwTMBuYM+7bjndippWOOwuu0i50I=";
+    hash = "sha256-TIH7yB9pOcoQohJq8l26ObGNMHKxO7o3sT/4JC3JUzM=";
   };
 
   postPatch = ''
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-w9p8e0KlfTiqcxz0jMnIcnJI3zQiE8qIDAjjLRDodWo=";
+    outputHash = "sha256-IK2D+/Gfkd5pJx7gnFKhgoLzgG5B+K5/if58Cx0+pP4=";
     outputHashMode = "recursive";
   };
 
