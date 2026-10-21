From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxtst: 1.2.5 -> 1.2.6
Date: Wed, 21 Oct 2026 03:47:55 +0000
Message-ID: <576666.patch.fa8414538b82@nixpkgs.nixlore.dev>
In-Reply-To: <576666@nixpkgs.nixlore.dev>
References: <576666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576666/commits/fa8414538b82d5c9d5e81e01beea11394f796669
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a107f0bec3c7af4c37b3e67ec3442a7f1118d323)
---
 pkgs/by-name/li/libxtst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxtst/package.nix b/pkgs/by-name/li/libxtst/package.nix
index 6cd9ababca26..64a7a683d3b6 100644
--- a/pkgs/by-name/li/libxtst/package.nix
+++ b/pkgs/by-name/li/libxtst/package.nix
@@ -12,11 +12,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxtst";
-  version = "1.2.5";
+  version = "1.2.6";
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXtst-${finalAttrs.version}.tar.xz";
-    hash = "sha256-tQ1MJblwCadEcGwQOcWY9NjmSRDJ/eOBmU4criNdkkI=";
+    hash = "sha256-+U8LN8B9gNh38+2iwkBcx+YqqYQvYxA1SqNJ49ZqT+U=";
   };
 
   strictDeps = true;
