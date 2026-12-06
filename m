From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] macaulay2: libz -> zlib
Date: Sun, 06 Dec 2026 01:23:46 +0000
Message-ID: <598159.patch.559fe097e125@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/559fe097e1253f116929145d480359aff09ba3ae
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a9efbe35ef06388ccf3f58e17bba2cbb2c81a16)
---
 pkgs/by-name/ma/macaulay2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index 99e78c3ac8b7..552754300f28 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -31,7 +31,7 @@
   jansson,
   libffi,
   libxml2,
-  libz,
+  zlib,
   lrs,
   mathic,
   mathicgb,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     jansson
     libffi
     libxml2
-    libz
+    zlib
     mathic
     mathicgb
     memtailor
