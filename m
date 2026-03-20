From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jemalloc: remove unnecessary `autogen` dependency
Date: Fri, 20 Mar 2026 05:22:34 +0000
Message-ID: <501519.patch.834604d1534e@nixpkgs.nixlore.dev>
In-Reply-To: <501519@nixpkgs.nixlore.dev>
References: <501519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501519/commits/834604d1534ed132207fdcd0978408051f66ed11
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jemalloc/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 0871ff1d4d61..f701b0782553 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  autogen,
   autoconf,
   automake,
   # By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
@@ -57,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    autogen
     autoconf
     automake
   ];
