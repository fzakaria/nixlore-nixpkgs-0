From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stress-ng: remove libgcrypt dependency
Date: Wed, 16 Sep 2026 15:34:54 +0000
Message-ID: <563950.patch.f7d14988531c@nixpkgs.nixlore.dev>
In-Reply-To: <563950@nixpkgs.nixlore.dev>
References: <563950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563950/commits/f7d14988531c1b562c9a0e9fbe89703f86b6d31f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused
---
 pkgs/by-name/st/stress-ng/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/st/stress-ng/package.nix b/pkgs/by-name/st/stress-ng/package.nix
index 07eec97e6b2d..7c65dc73dc1a 100644
--- a/pkgs/by-name/st/stress-ng/package.nix
+++ b/pkgs/by-name/st/stress-ng/package.nix
@@ -9,7 +9,6 @@
   libapparmor,
   libbsd,
   libcap,
-  libgcrypt,
   lksctp-tools,
   zlib,
   libglvnd,
@@ -35,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     judy
     libbsd
-    libgcrypt
     zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
