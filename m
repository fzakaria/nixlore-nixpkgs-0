From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/42] harmonoid: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:29 +0000
Message-ID: <597288.patch.f4b361e48b12@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/f4b361e48b12bed9103c8c06c67dd7c0b50afe99
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2251352e268d53475963db47170a80faad7af210)
---
 pkgs/by-name/ha/harmonoid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harmonoid/package.nix b/pkgs/by-name/ha/harmonoid/package.nix
index 5ee7b5220193..b05884c2b669 100644
--- a/pkgs/by-name/ha/harmonoid/package.nix
+++ b/pkgs/by-name/ha/harmonoid/package.nix
@@ -8,7 +8,7 @@
   cairo,
   gdk-pixbuf,
   gtk3,
-  libz,
+  zlib,
   pango,
   harfbuzz,
   atkmm,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     gdk-pixbuf
     gtk3
-    libz
+    zlib
     pango
     harfbuzz
     atkmm
