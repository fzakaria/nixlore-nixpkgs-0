From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] umbriel: 0-unstable-2026-12-01 -> 0-unstable-2026-12-07
Date: Mon, 07 Dec 2026 20:58:40 +0000
Message-ID: <598928.patch.6d1a9274e91f@nixpkgs.nixlore.dev>
In-Reply-To: <598928@nixpkgs.nixlore.dev>
References: <598928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598928/commits/6d1a9274e91f83985afb6776c59a009e16edccf0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs `bashInteractive` to test its bash completions(standard bash
doesn't have the `complete` command)
---
 pkgs/by-name/um/umbriel/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 575c1466afcf..095fbf0ed8ad 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -6,6 +6,7 @@
   ninja,
   pkg-config,
   wayland-scanner,
+  bashInteractive,
   wayland,
   wayland-protocols,
   wlroots_0_20,
@@ -33,7 +34,7 @@
 }:
 stdenv.mkDerivation {
   pname = "umbriel";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-07";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,8 +43,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "umbriel";
     # No tagged releases yet
-    rev = "ec129eb511d1d46eee31a63fdc0f9f39c9e35381";
-    hash = "sha256-0so/bKthyEswRKChfflYDKU9L5XnyjxsDoGnFTHDseI=";
+    rev = "dc7e8a940a900eded161b1f20c35d73c7061d8ac";
+    hash = "sha256-ELYxvN4fSz8FS2aNHf/v6bRTSYHvo7wt8qAZ8wQal5U=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +53,7 @@ stdenv.mkDerivation {
     ninja
     pkg-config
     wayland-scanner
+    bashInteractive
   ];
 
   buildInputs = [
