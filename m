From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] editres: 1.0.9 -> 1.1.1
Date: Sun, 23 Aug 2026 03:13:23 +0000
Message-ID: <555599.patch.7ee59fb369ef@nixpkgs.nixlore.dev>
In-Reply-To: <555599@nixpkgs.nixlore.dev>
References: <555599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555599/commits/7ee59fb369ef507343fb1184fba2adfe3dc0fba1
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editres/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/editres/package.nix b/pkgs/by-name/ed/editres/package.nix
index e75421201235..8fefcf470576 100644
--- a/pkgs/by-name/ed/editres/package.nix
+++ b/pkgs/by-name/ed/editres/package.nix
@@ -17,7 +17,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "editres";
-  version = "1.0.9";
+  version = "1.1.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "editres";
     tag = "editres-${finalAttrs.version}";
-    hash = "sha256-fdp6j8zS8mtzHpG9js9c8iIt1vsKsqGG9MdkpLh8UB0=";
+    hash = "sha256-JDRa3IVHw44SQ+eYICoTlhVY0+9q+Bul8zQ/zTU9QiY=";
   };
 
   strictDeps = true;
