From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/42] saunafs: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:54 +0000
Message-ID: <597089.patch.da1ccc45f3a2@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/da1ccc45f3a261e06d62824a47342a4aa8709727
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saunafs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
index 61d79763ceec..4d983d49fdce 100644
--- a/pkgs/by-name/sa/saunafs/package.nix
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -17,7 +17,7 @@
   isa-l,
   judy,
   prometheus-cpp,
-  libz,
+  zlib,
   gtest,
 }:
 
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     isa-l
     judy
     prometheus-cpp
-    libz
+    zlib
     gtest
   ];
 
