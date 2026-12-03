From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/42] macaulay2: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:45 +0000
Message-ID: <597089.patch.8a9efbe35ef0@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/8a9efbe35ef06388ccf3f58e17bba2cbb2c81a16
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
