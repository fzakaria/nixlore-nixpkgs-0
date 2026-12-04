From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/42] cato-client: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:18 +0000
Message-ID: <597288.patch.1b59aad27c14@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/1b59aad27c14905ba03c980870800ee6db9bbddf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0efb901074ad8191aa7b45e853bf894f0d8216c7)
---
 pkgs/by-name/ca/cato-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cato-client/package.nix b/pkgs/by-name/ca/cato-client/package.nix
index 0f2dc5d9da82..d114b4f3e29e 100644
--- a/pkgs/by-name/ca/cato-client/package.nix
+++ b/pkgs/by-name/ca/cato-client/package.nix
@@ -4,7 +4,7 @@
   writeScript,
   autoPatchelfHook,
   dpkg,
-  libz,
+  zlib,
   lib,
 }:
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libz
+    zlib
     stdenv.cc.cc
   ];
 
