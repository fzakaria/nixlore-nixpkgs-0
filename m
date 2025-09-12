From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davfs2: remove merged patch
Date: Fri, 12 Sep 2025 08:15:06 +0000
Message-ID: <442301.patch.642e0de49db2@nixpkgs.nixlore.dev>
In-Reply-To: <442301@nixpkgs.nixlore.dev>
References: <442301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442301/commits/642e0de49db2fae40ca44c621a290a7acfa0f636
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davfs2/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/da/davfs2/package.nix b/pkgs/by-name/da/davfs2/package.nix
index 84d085e0321a..a39b9e31b478 100644
--- a/pkgs/by-name/da/davfs2/package.nix
+++ b/pkgs/by-name/da/davfs2/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   neon,
   procps,
@@ -37,11 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./0002-Make-sure-that-the-setuid-wrapped-umount-is-invoked.patch {
       inherit wrapperDir;
     })
-    (fetchpatch {
-      name = "neon-34.patch";
-      url = "https://github.com/alisarctl/davfs2/commit/2693a9a2656b70a64ee851d5c22a2945d840dcbb.diff";
-      hash = "sha256-KK+4cjrUrWcyY6F5otNgrZ4BojJ4NiMm/Y1zejCt4Tc=";
-    })
   ];
 
   configureFlags = [
