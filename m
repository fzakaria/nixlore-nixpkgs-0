From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fex: remove unnecessary jemalloc dependency
Date: Sat, 21 Mar 2026 20:21:16 +0000
Message-ID: <502021.patch.82410ccbbb4e@nixpkgs.nixlore.dev>
In-Reply-To: <502021@nixpkgs.nixlore.dev>
References: <502021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502021/commits/82410ccbbb4ec2a33e38c9e5a28da5432963265b
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was kept by mistake before I added the jemalloc_glibc submodule to be
fetched
---
 pkgs/by-name/fe/fex/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 3186c5764f49..030000e64d48 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -7,7 +7,6 @@
   pkg-config,
   python3,
   nix-update-script,
-  jemalloc,
   xxHash,
   fmt,
   libxml2,
@@ -193,7 +192,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withQt qt6.wrapQtAppsHook;
 
   buildInputs = [
-    jemalloc
     xxHash
     fmt
     libxml2
