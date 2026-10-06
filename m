From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umbriel: 0-unstable-2026-10-04 -> 0-unstable-2026-10-06
Date: Tue, 06 Oct 2026 18:51:23 +0000
Message-ID: <570977.patch.6ff36714a8d0@nixpkgs.nixlore.dev>
In-Reply-To: <570977@nixpkgs.nixlore.dev>
References: <570977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570977/commits/6ff36714a8d0efa2b72aba087c3547d484864c3d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual update since this adds a `libdisplay-info` dependency, per
upstream. Don't want autoupdates to break.
---
 pkgs/by-name/um/umbriel/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 03858e768ac1..4bbf18047842 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -11,6 +11,7 @@
   wlroots_0_20,
   libxkbcommon,
   libinput,
+  libdisplay-info,
   pixman,
   cairo,
   pango,
@@ -30,7 +31,7 @@
 }:
 stdenv.mkDerivation {
   pname = "umbriel";
-  version = "0-unstable-2026-10-04";
+  version = "0-unstable-2026-10-06";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -39,8 +40,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "umbriel";
     # No tagged releases yet
-    rev = "6adcbc043c7462871874e87d12587082f77d78f3";
-    hash = "sha256-vhaVNM/GM1fZcY3lsggNcr+NrwUmoCd/zBJz09vwjc8=";
+    rev = "9091e3feb75473f38a6cc300ea99f03ad0b2b6e8";
+    hash = "sha256-YwWujqwEAN2uw+zYeu6G8DQlEq4WjZhTAFFAjRQuALk=";
   };
 
   nativeBuildInputs = [
@@ -58,6 +59,7 @@ stdenv.mkDerivation {
     wlroots_0_20
     libxkbcommon
     libinput
+    libdisplay-info
     pixman
     tomlplusplus
     libGL
