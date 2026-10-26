From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: 2.7.0 -> 2.7.1
Date: Mon, 26 Oct 2026 02:52:05 +0000
Message-ID: <579059.patch.c2890e0f8126@nixpkgs.nixlore.dev>
In-Reply-To: <579059@nixpkgs.nixlore.dev>
References: <579059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579059/commits/c2890e0f81269c43bffd531cc72149ee83d61d33
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/go-vikunja/vikunja/blob/v2.7.1/CHANGELOG.md
---
 pkgs/by-name/vi/vikunja/desktop.nix  | 2 +-
 pkgs/by-name/vi/vikunja/frontend.nix | 2 +-
 pkgs/by-name/vi/vikunja/package.nix  | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja/desktop.nix b/pkgs/by-name/vi/vikunja/desktop.nix
index e010c64ddc5a..43eca6c9fceb 100644
--- a/pkgs/by-name/vi/vikunja/desktop.nix
+++ b/pkgs/by-name/vi/vikunja/desktop.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-Th37DOkG/vQcyrzKDMplruiMhH4AlGF6UdXtGJTC96c=";
+    hash = "sha256-bUiLKzZJWGscGiKn0oNaaMbSsW/vF0FNUal5Gv7n278=";
   };
 
   env = {
diff --git a/pkgs/by-name/vi/vikunja/frontend.nix b/pkgs/by-name/vi/vikunja/frontend.nix
index 4552a7e71138..af3aef3ae2c6 100644
--- a/pkgs/by-name/vi/vikunja/frontend.nix
+++ b/pkgs/by-name/vi/vikunja/frontend.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-CmJLUNEri41a8pQBC+YLqczkxueT4sp1mHkw2M/TL30=";
+    hash = "sha256-sYExFie9w5lEzIx21Y6QNrdDAw0Bf3GWyosokIn1xhc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 9240394da584..bb881c5ea955 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -27,13 +27,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "vikunja";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "go-vikunja";
     repo = "vikunja";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Gy6LRbD6LfWjKwuzj+EBAiSkZluChFVC4qhZgQbeZc8=";
+    hash = "sha256-2al0tCOrqHrbAO+sEXFq3F/Z9OxWhsMhI0/pRjUSE/o=";
   };
 
   nativeBuildInputs =
@@ -54,7 +54,7 @@ buildGoModule (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
-  vendorHash = "sha256-NLtp+2QyfS06W/Puuo5MEqalpLc9NodoPqtDJPBbOH4=";
+  vendorHash = "sha256-KNULERGXkog/W3kGck+B/kwN4+CZxqavvI0RKYIj/V4=";
 
   frontend = callPackage ./frontend.nix {
     inherit (finalAttrs) src version;
