From: "Stephan" <stephan.siegl@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sioyek: 2.0.0-unstable-2026-06-06 -> 2.0.0-unstable-2026-06-13
Date: Sun, 14 Jun 2026 12:08:56 +0000
Message-ID: <531634.patch.21d55ae372c1@nixpkgs.nixlore.dev>
In-Reply-To: <531634@nixpkgs.nixlore.dev>
References: <531634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531634/commits/21d55ae372c16ecd4c4cbb22db9eb92f9b10d688
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index c08a0f31c9d7..fafb4e15ddf8 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2026-06-06";
+  version = "2.0.0-unstable-2026-06-13";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "96a5b0aebbacffdd9c8ddefd6efd3413828d0f37";
-    hash = "sha256-kCblPkBZETNmkX1RCQRR/zLBbAMhlB2svNCSltSeNlg=";
+    rev = "552008ace47614dbc21a0d41060b25f08767a4b6";
+    hash = "sha256-yzisnz/7pl7IgUK24CqivPoau17rIiu7n0Z20q7UXy8=";
   };
 
   buildInputs = [
@@ -91,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       podocarp
       stephen-huan
       xyven1
+      stephsi
     ];
     platforms = lib.platforms.unix;
   };
